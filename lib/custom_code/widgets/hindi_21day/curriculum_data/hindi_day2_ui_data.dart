import 'package:flutter/material.dart';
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

/// 🇮🇳 Hindi Day 2 Curriculum Adapter (100% Fresh Content — Zero Repeats from Day 1)
/// Focus: Hindi Numbers (1–10), Family, Everyday Objects, Present Verbs & Possession ("मेरे पास").
class HindiDay2UiData {
  /// 1️⃣ Hindi Numbers 1–10 Spelling Master (Step 1 — Zero Day 1 overlap)
  static const List<EssentialWordModel> day2SpellingWords = [
    EssentialWordModel(
      word: 'एक',
      phonetic: 'ek  •  /ek/',
      color: Color(0xFF10B981),
      meaningMl: 'ഒന്ന് (1 — One)',
      hindiMeaning: 'एक (1)',
      tamilMeaning: 'ஒன்று (1)',
      teluguMeaning: 'ఒకటి (1)',
      kannadaMeaning: 'ಒಂದು (1)',
      exampleSentence: 'Mere paas ek kitaab hai (I have one book).',
    ),
    EssentialWordModel(
      word: 'दो',
      phonetic: 'do  •  /do/',
      color: Color(0xFF38BDF8),
      meaningMl: 'രണ്ട് (2 — Two)',
      hindiMeaning: 'दो (2)',
      tamilMeaning: 'இரண்டு (2)',
      teluguMeaning: 'రెండు (2)',
      kannadaMeaning: 'ಎರಡು (2)',
      exampleSentence: 'Do kalam dijiye (Give two pens).',
    ),
    EssentialWordModel(
      word: 'तीन',
      phonetic: 'teen  •  /teen/',
      color: Color(0xFFA855F7),
      meaningMl: 'മൂന്ന് (3 — Three)',
      hindiMeaning: 'तीन (3)',
      tamilMeaning: 'மூன்று (3)',
      teluguMeaning: 'మూడు (3)',
      kannadaMeaning: 'ಮೂರು (3)',
      exampleSentence: 'Teen din (Three days).',
    ),
    EssentialWordModel(
      word: 'चार',
      phonetic: 'chaar  •  /chaar/',
      color: Color(0xFFF59E0B),
      meaningMl: 'നാല് (4 — Four)',
      hindiMeaning: 'चार (4)',
      tamilMeaning: 'நான்கு (4)',
      teluguMeaning: 'నాలుగు (4)',
      kannadaMeaning: 'ನಾಲ್ಕು (4)',
      exampleSentence: 'Chaar kursi (Four chairs).',
    ),
    EssentialWordModel(
      word: 'पाँच',
      phonetic: 'paanch  •  /paanch/',
      color: Color(0xFFEF4444),
      meaningMl: 'അഞ്ച് (5 — Five)',
      hindiMeaning: 'पाँच (5)',
      tamilMeaning: 'ஐந்து (5)',
      teluguMeaning: 'ఐదు (5)',
      kannadaMeaning: 'ಐದು (5)',
      exampleSentence: 'Paanch minute rukiye (Wait five minutes).',
    ),
    EssentialWordModel(
      word: 'छह',
      phonetic: 'chhah  •  /chhah/',
      color: Color(0xFF06B6D4),
      meaningMl: 'ആറ് (6 — Six)',
      hindiMeaning: 'छह (6)',
      tamilMeaning: 'ஆறு (6)',
      teluguMeaning: 'ఆరు (6)',
      kannadaMeaning: 'ಆರು (6)',
      exampleSentence: 'Chhah baje hain (It is six o\'clock).',
    ),
    EssentialWordModel(
      word: 'सात',
      phonetic: 'saat  •  /saat/',
      color: Color(0xFF3B82F6),
      meaningMl: 'ഏഴ് (7 — Seven)',
      hindiMeaning: 'सात (7)',
      tamilMeaning: 'ஏழு (7)',
      teluguMeaning: 'ఏడు (7)',
      kannadaMeaning: 'ಏಳು (7)',
      exampleSentence: 'Hafte mein saat din (Seven days in a week).',
    ),
    EssentialWordModel(
      word: 'आठ',
      phonetic: 'aath  •  /aath/',
      color: Color(0xFFEC4899),
      meaningMl: 'എട്ട് (8 — Eight)',
      hindiMeaning: 'आठ (8)',
      tamilMeaning: 'எட்டு (8)',
      teluguMeaning: 'ఎనిమిది (8)',
      kannadaMeaning: 'ಎಂಟು (8)',
      exampleSentence: 'Subah aath baje (At eight in the morning).',
    ),
    EssentialWordModel(
      word: 'नौ',
      phonetic: 'nau  •  /nau/',
      color: Color(0xFF14B8A6),
      meaningMl: 'ഒമ്പത് (9 — Nine)',
      hindiMeaning: 'नौ (9)',
      tamilMeaning: 'ஒன்பது (9)',
      teluguMeaning: 'తొమ్మిది (9)',
      kannadaMeaning: 'ಒಂಬತ್ತು (9)',
      exampleSentence: 'Nau baje office (Office at nine).',
    ),
    EssentialWordModel(
      word: 'दस',
      phonetic: 'das  •  /das/',
      color: Color(0xFF8B5CF6),
      meaningMl: 'പത്ത് (10 — Ten)',
      hindiMeaning: 'दस (10)',
      tamilMeaning: 'பத்து (10)',
      teluguMeaning: 'పది (10)',
      kannadaMeaning: 'ಹತ್ತು (10)',
      exampleSentence: 'Das rupaye (Ten rupees).',
    ),
  ];

  /// 2️⃣ Day 2 Sentence Builder Rounds (Step 2 — Family, Numbers & Work)
  static const List<SentenceChallengeRound> day2SentenceRounds = [
    SentenceChallengeRound(
      id: 201,
      sentence: 'मेरे पास नई गाड़ी है',
      translationMl: 'Mere paas nayi gaadi hai — എനിക്ക് പുതിയ കാറുണ്ട്',
      translationHi: 'मेरे पास नई गाड़ी है — I have a new car',
      translationTa: 'Mere paas nayi gaadi hai — என்னிடம் புதிய கார் உள்ளது',
      hint: 'Mere paas nayi gaadi hai — I have a new car',
      tiles: [
        SentenceTileData(id: 'hd2_1_1', word: 'मेरे पास', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_1_2', word: 'नई गाड़ी', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd2_1_3', word: 'है', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 202,
      sentence: 'पिताजी दफ़्तर में हैं',
      translationMl: 'Pitaji daftar mein hain — അച്ഛൻ ഓഫീസിലാണ്',
      translationHi: 'पिताजी दफ़्तर में हैं — Father is in the office',
      translationTa: 'Pitaji daftar mein hain — அப்பா அலுவலகத்தில் இருக்கிறார்',
      hint: 'Pitaji daftar mein hain — Father is in the office',
      tiles: [
        SentenceTileData(id: 'hd2_2_1', word: 'पिताजी', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd2_2_2', word: 'दफ़्तर में', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_2_3', word: 'हैं', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 203,
      sentence: 'माँ खाना बनाती हैं',
      translationMl: 'Maa khaana banaati hain — അമ്മ ഭക്ഷണം ഉണ്ടാക്കുന്നു',
      translationHi: 'माँ खाना बनाती हैं — Mother cooks food',
      translationTa: 'Maa khaana banaati hain — அம்மா சமைக்கிறார்',
      hint: 'Maa khaana banaati hain — Mother cooks food',
      tiles: [
        SentenceTileData(id: 'hd2_3_1', word: 'माँ', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd2_3_2', word: 'खाना', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_3_3', word: 'बनाती हैं', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 204,
      sentence: 'मेरा भाई स्कूल जाता है',
      translationMl: 'Mera bhai school jaata hai — എന്റെ സഹോദരൻ സ്കൂളിൽ പോകുന്നു',
      translationHi: 'मेरा भाई स्कूल जाता है — My brother goes to school',
      translationTa: 'Mera bhai school jaata hai — என் சகோதரன் பள்ளிக்கு செல்கிறான்',
      hint: 'Mera bhai school jaata hai — My brother goes to school',
      tiles: [
        SentenceTileData(id: 'hd2_4_1', word: 'मेरा भाई', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_4_2', word: 'स्कूल', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd2_4_3', word: 'जाता है', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 205,
      sentence: 'मेज़ पर एक कलम है',
      translationMl: 'Mez par ek kalam hai — മേശപ്പുറത്ത് ഒരു പേനയുണ്ട്',
      translationHi: 'मेज़ पर एक कलम है — There is a pen on the table',
      translationTa: 'Mez par ek kalam hai — மேசையில் ஒரு பேனா உள்ளது',
      hint: 'Mez par ek kalam hai — There is a pen on the table',
      tiles: [
        SentenceTileData(id: 'hd2_5_1', word: 'मेज़ पर', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd2_5_2', word: 'एक कलम', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_5_3', word: 'है', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 206,
      sentence: 'मुझे एक कप चाय चाहिए',
      translationMl: 'Mujhe ek cup chai chahiye — എനിക്ക് ഒരു കപ്പ് ചായ വേണം',
      translationHi: 'मुझे एक कप चाय चाहिए — I want a cup of tea',
      translationTa: 'Mujhe ek cup chai chahiye — எனக்கு ஒரு கப் தேநீர் வேண்டும்',
      hint: 'Mujhe ek cup chai chahiye — I want a cup of tea',
      tiles: [
        SentenceTileData(id: 'hd2_6_1', word: 'मुझे', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd2_6_2', word: 'एक कप चाय', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd2_6_3', word: 'चाहिए', colorType: SentenceTileColor.magenta),
      ],
    ),
    SentenceChallengeRound(
      id: 207,
      sentence: 'हम बाज़ार जाते हैं',
      translationMl: 'Hum baazaar jaate hain — ഞങ്ങൾ മാർക്കറ്റിലേക്ക് പോകുന്നു',
      translationHi: 'हम बाज़ार जाते हैं — We go to the market',
      translationTa: 'Hum baazaar jaate hain — நாம் சந்தைக்கு செல்கிறோம்',
      hint: 'Hum baazaar jaate hain — We go to the market',
      tiles: [
        SentenceTileData(id: 'hd2_7_1', word: 'हम', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_7_2', word: 'बाज़ार', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd2_7_3', word: 'जाते हैं', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 208,
      sentence: 'मेरी बहन होशियार है',
      translationMl: 'Meri behan hoshiyaar hai — എന്റെ സഹോദരി മിടുക്കിയാണ്',
      translationHi: 'मेरी बहन होशियार है — My sister is smart',
      translationTa: 'Meri behan hoshiyaar hai — என் சகோதரி புத்திசாலி',
      hint: 'Meri behan hoshiyaar hai — My sister is smart',
      tiles: [
        SentenceTileData(id: 'hd2_8_1', word: 'मेरी बहन', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd2_8_2', word: 'होशियार', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd2_8_3', word: 'है', colorType: SentenceTileColor.cyan),
      ],
    ),
  ];

  /// 3️⃣ Day 2 Vocabulary Car Drive Checkpoints (16 Fresh Everyday Objects & Family)
  static const List<Map<String, dynamic>> day2VocabCheckpoints = [
    {'word': 'पिताजी', 'meaningEn': 'Pitaji — Father', 'meaningMl': 'അച്ഛൻ', 'meaningNative': 'Pitaji — അച്ഛൻ', 'emoji': '👨', 'sentence': 'मेरे पिताजी दफ़्तर में हैं (Mere pitaji daftar mein hain)', 'sentenceMl': 'എന്റെ അച്ഛൻ ഓഫീസിലാണ്'},
    {'word': 'माँ', 'meaningEn': 'Maa — Mother', 'meaningMl': 'അമ്മ', 'meaningNative': 'Maa — അമ്മ', 'emoji': '👩', 'sentence': 'मेरी माँ बहुत दयालु हैं (Meri maa bahut dayaalu hain)', 'sentenceMl': 'എന്റെ അമ്മ ദയാലുവാണ്'},
    {'word': 'भाई', 'meaningEn': 'Bhai — Brother', 'meaningMl': 'സഹോദരൻ', 'meaningNative': 'Bhai — സഹോദരൻ', 'emoji': '🧑', 'sentence': 'मेरा भाई छात्र है (Mera bhai chhaatr hai)', 'sentenceMl': 'എന്റെ സഹോദരൻ വിദ്യാർത്ഥിയാണ്'},
    {'word': 'बहन', 'meaningEn': 'Behan — Sister', 'meaningMl': 'സഹോദരി', 'meaningNative': 'Behan — സഹോദരി', 'emoji': '👧', 'sentence': 'मेरी बहन होशियार है (Meri behan hoshiyaar hai)', 'sentenceMl': 'എന്റെ സഹോദരി മിടുക്കിയാണ്'},
    {'word': 'कलम', 'meaningEn': 'Kalam — Pen', 'meaningMl': 'പേന', 'meaningNative': 'Kalam — പേന', 'emoji': '🖊️', 'sentence': 'यह नीला कलम है (Yeh neela kalam hai)', 'sentenceMl': 'ഇത് നീല പേനയാണ്'},
    {'word': 'मेज़', 'meaningEn': 'Mez — Table', 'meaningMl': 'മേശ', 'meaningNative': 'Mez — മേശ', 'emoji': '🪑', 'sentence': 'किताब मेज़ पर है (Kitaab mez par hai)', 'sentenceMl': 'പുസ്തകം മേശപ്പുറത്താണ്'},
    {'word': 'गाड़ी', 'meaningEn': 'Gaadi — Car', 'meaningMl': 'കാർ', 'meaningNative': 'Gaadi — കാർ', 'emoji': '🚗', 'sentence': 'मेरी गाड़ी तेज़ है (Meri gaadi tez hai)', 'sentenceMl': 'എന്റെ കാർ വേഗതയുള്ളതാണ്'},
    {'word': 'फोन', 'meaningEn': 'Phone — Phone', 'meaningMl': 'ഫോൺ', 'meaningNative': 'Phone — ഫോൺ', 'emoji': '📱', 'sentence': 'मेरा फोन नया है (Mera phone naya hai)', 'sentenceMl': 'എന്റെ ഫോൺ പുതിയതാണ്'},
    {'word': 'दफ़्तर', 'meaningEn': 'Daftar — Office', 'meaningMl': 'ഓഫീസ്', 'meaningNative': 'Daftar — ഓഫീസ്', 'emoji': '💼', 'sentence': 'मैं दफ़्तर में काम करता हूँ (Main daftar mein kaam karta hoon)', 'sentenceMl': 'ഞാൻ ഓഫീസിൽ ജോലി ചെയ്യുന്നു'},
    {'word': 'स्कूल', 'meaningEn': 'School — School', 'meaningMl': 'സ്കൂൾ', 'meaningNative': 'School — സ്കൂൾ', 'emoji': '🏫', 'sentence': 'स्कूल पास है (School paas hai)', 'sentenceMl': 'സ്കൂൾ അടുത്താണ്'},
    {'word': 'दरवाज़ा', 'meaningEn': 'Darwaaza — Door', 'meaningMl': 'വാതിൽ', 'meaningNative': 'Darwaaza — വാതിൽ', 'emoji': '🚪', 'sentence': 'दरवाज़ा खोलिए (Darwaaza kholiye)', 'sentenceMl': 'വാതിൽ തുറക്കൂ'},
    {'word': 'खिड़की', 'meaningEn': 'Khidki — Window', 'meaningMl': 'ജനൽ', 'meaningNative': 'Khidki — ജനൽ', 'emoji': '🪟', 'sentence': 'खिड़की बड़ी है (Khidki badi hai)', 'sentenceMl': 'ജനൽ വലുതാണ്'},
    {'word': 'कॉफ़ी', 'meaningEn': 'Coffee — Coffee', 'meaningMl': 'കാപ്പി', 'meaningNative': 'Coffee — കാപ്പി', 'emoji': '☕', 'sentence': 'मुझे गरम कॉफ़ी पसंद है (Mujhe garam coffee pasand hai)', 'sentenceMl': 'എനിക്ക് ചൂടുള്ള കാപ്പി ഇഷ്ടമാണ്'},
    {'word': 'चाय', 'meaningEn': 'Chai — Tea', 'meaningMl': 'ചായ', 'meaningNative': 'Chai — ചായ', 'emoji': '🍵', 'sentence': 'चाय बहुत स्वादिष्ट है (Chai bahut swaadisht hai)', 'sentenceMl': 'ചായ വളരെ രുചികരമാണ്'},
    {'word': 'रोटी', 'meaningEn': 'Roti — Bread', 'meaningMl': 'റൊട്ടി', 'meaningNative': 'Roti — റൊട്ടി', 'emoji': '🍞', 'sentence': 'हम ताज़ा रोटी खाते हैं (Hum taaza roti khaate hain)', 'sentenceMl': 'ഞങ്ങൾ പുതിയ റൊട്ടി കഴിക്കുന്നു'},
    {'word': 'बाज़ार', 'meaningEn': 'Baazaar — Market', 'meaningMl': 'മാർക്കറ്റ്', 'meaningNative': 'Baazaar — മാർക്കറ്റ്', 'emoji': '🛍️', 'sentence': 'हम बाज़ार जाते हैं (Hum baazaar jaate hain)', 'sentenceMl': 'ഞങ്ങൾ മാർക്കറ്റിലേക്ക് പോകുന്നു'},
  ];

  /// 4️⃣ Spoken Hindi Practice Simulator Plan (Step 4 — 8 Fresh Exchanges)
  static const DaySpokenSimulatorPlan day2SpokenPlan = DaySpokenSimulatorPlan(
    day: 2,
    topicTitle: 'Spoken Hindi — Day 2 Family, Work & Shopping',
    topicTitleMl: 'സ്പോക്കൺ ഹിന്ദി — ദിവസം 2 കുടുംബവും ജോലിയും',
    scenarioContext: 'Practice talking about your family, work, and daily items in Hindi!',
    exchanges: [
      SpokenDialogueExchange(
        stepIndex: 1,
        avatarPrompt: 'आप क्या काम करते हैं? (Aap kya kaam karte hain?)',
        avatarPromptMl: 'നിങ്ങൾ എന്താണ് ജോലി ചെയ്യുന്നത്?',
        responseOptions: [
          'मैं एक कंपनी में इंजीनियर हूँ (Main ek company mein engineer hoon)',
          'यह दरवाज़ा है (Yeh darwaaza hai)',
          'तीन रुपये (Teen rupaye)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Say "Main [Job] hoon" to share your profession.',
      ),
      SpokenDialogueExchange(
        stepIndex: 2,
        avatarPrompt: 'आपके कितने भाई-बहन हैं? (Aapke kitne bhai-behan hain?)',
        avatarPromptMl: 'നിങ്ങൾക്ക് എത്ര സഹോദരങ്ങളുണ്ട്?',
        responseOptions: [
          'मेरे एक भाई और एक बहन हैं (Mere ek bhai aur ek behan hain)',
          'गरम कॉफ़ी (Garam coffee)',
          'मेज़ पर (Mez par)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Mere ... hain" = I have ...',
      ),
      SpokenDialogueExchange(
        stepIndex: 3,
        avatarPrompt: 'आपका फोन कहाँ है? (Aapka phone kahaan hai?)',
        avatarPromptMl: 'നിങ്ങളുടെ ഫോൺ എവിടെയാണ്?',
        responseOptions: [
          'मेरा फोन मेज़ पर है (Mera phone mez par hai)',
          'माँ घर में हैं (Maa ghar mein hain)',
          'पाँच (Paanch)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Mez par" = On the table.',
      ),
      SpokenDialogueExchange(
        stepIndex: 4,
        avatarPrompt: 'क्या आपको चाय या कॉफ़ी चाहिए? (Kya aapko chai ya coffee chahiye?)',
        avatarPromptMl: 'നിങ്ങൾക്ക് ചായയാണോ കാപ്പിയാണോ വേണ്ടത്?',
        responseOptions: [
          'मुझे एक कप गरम चाय चाहिए (Mujhe ek cup garam chai chahiye)',
          'दफ़्तर बंद है (Daftar band hai)',
          'मेरा भाई (Mera bhai)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Use "Mujhe ... chahiye" for polite ordering!',
      ),
      SpokenDialogueExchange(
        stepIndex: 5,
        avatarPrompt: 'क्या आपके पास कलम है? (Kya aapke paas kalam hai?)',
        avatarPromptMl: 'നിങ്ങളുടെ കയ്യിൽ പേന ഉണ്ടോ?',
        responseOptions: [
          'जी हाँ, मेरे पास दो कलम हैं (Jee haan, mere paas do kalam hain)',
          'बाज़ार दूर है (Baazaar door hai)',
          'आठ बजे (Aath baje)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Mere paas ..." = I have ...',
      ),
      SpokenDialogueExchange(
        stepIndex: 6,
        avatarPrompt: 'आप किस समय दफ़्तर जाते हैं? (Aap kis samay daftar jaate hain?)',
        avatarPromptMl: 'നിങ്ങൾ എത്ര മണിക്കാണ് ഓഫീസിൽ പോകുന്നത്?',
        responseOptions: [
          'मैं सुबह नौ बजे दफ़्तर जाता हूँ (Main subah nau baje daftar jaata hoon)',
          'रोटी अच्छी है (Roti acchi hai)',
          'नया फोन (Naya phone)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Combine numbers 1–10 with "बजे" (o\'clock)!',
      ),
      SpokenDialogueExchange(
        stepIndex: 7,
        avatarPrompt: 'यह किताब कितने की है? (Yeh kitaab kitne ki hai?)',
        avatarPromptMl: 'ഈ പുസ്തകത്തിന് എത്ര രൂപയാണ്?',
        responseOptions: [
          'यह सौ रुपये की है (Yeh sau rupaye ki hai)',
          'खिड़की खुली है (Khidki khuli hai)',
          'मैं छात्र हूँ (Main chhaatr hoon)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Kitne ki hai?" = How much does it cost?',
      ),
      SpokenDialogueExchange(
        stepIndex: 8,
        avatarPrompt: 'क्या आप बाज़ार जा रहे हैं? (Kya aap baazaar ja rahe hain?)',
        avatarPromptMl: 'നിങ്ങൾ മാർക്കറ്റിലേക്ക് പോവുകയാണോ?',
        responseOptions: [
          'हाँ, मैं रोटी और फल खरीदने जा रहा हूँ (Haan, main roti aur phal khareedne ja raha hoon)',
          'एक कलम (Ek kalam)',
          'छह (Chhah)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Haan, main ja raha/rahi hoon" = Yes, I am going.',
      ),
    ],
  );

  /// 5️⃣ Useful Hindi Phrases (Step 5)
  static const DayUsefulPhrases day2UsefulPhrases = DayUsefulPhrases(
    day: 2,
    anchorTheme: 'Daily Needs & Possession (मेरे पास / मुझे चाहिए / क्या)',
    anchorWord: 'मेरे पास',
    emoji: '🛍️',
    descriptionEn: 'Learn how to say what you have (मेरे पास) and what you want (मुझे चाहिए)!',
    descriptionMl: '"എന്റെ കയ്യിലുണ്ട്" (मेरे पास), "എനിക്ക് വേണം" (मुझे चाहिए) എന്നിവ ഉപയോഗിക്കാൻ പഠിക്കാം!',
    phrases: [
      UsefulPhraseItem(
        phraseEn: 'मेरे पास एक सुंदर गाड़ी है',
        meaningMl: 'Mere paas ek sundar gaadi hai — എനിക്ക് മനോഹരമായ ഒരു കാറുണ്ട്',
        meaningTa: 'Mere paas ek sundar gaadi hai — என்னிடம் அழகான கார் உள்ளது',
        meaningHi: 'मेरे पास एक सुंदर गाड़ी है — I have a beautiful car',
        meaningKn: 'Mere paas ek sundar gaadi hai — ನನ್ನ ಬಳಿ ಸುಂದರ ಕಾರು ಇದೆ',
        anchorWord: 'मेरे पास',
        tip: '"मेरे पास" (Mere paas) = I have!',
      ),
      UsefulPhraseItem(
        phraseEn: 'मुझे एक कप कॉफ़ी चाहिए',
        meaningMl: 'Mujhe ek cup coffee chahiye — എനിക്ക് ഒരു കപ്പ് കാപ്പി വേണം',
        meaningTa: 'Mujhe ek cup coffee chahiye — எனக்கு ஒரு கப் காபி வேண்டும்',
        meaningHi: 'मुझे एक कप कॉफ़ी चाहिए — I want a cup of coffee',
        meaningKn: 'Mujhe ek cup coffee chahiye — ನನಗೆ ಒಂದು ಕಪ್ ಕಾಫಿ ಬೇಕು',
        anchorWord: 'चाहिए',
        tip: '"मुझे ... चाहिए" = I want / I would like!',
      ),
      UsefulPhraseItem(
        phraseEn: 'क्या आपके पास नीला कलम है?',
        meaningMl: 'Kya aapke paas neela kalam hai? — നിങ്ങളുടെ കയ്യിൽ നീല പേനയുണ്ടോ?',
        meaningTa: 'Kya aapke paas neela kalam hai? — உங்களிடம் நீலப் பேனா உள்ளதா?',
        meaningHi: 'Kya aapke paas neela kalam hai? — Do you have a blue pen?',
        meaningKn: 'Kya aapke paas neela kalam hai? — ನಿಮ್ಮ ಬಳಿ ನೀಲಿ ಪೆನ್ ಇದೆಯೇ?',
        anchorWord: 'क्या',
        tip: 'Start any Yes/No question with "क्या" (Kya)!',
      ),
      UsefulPhraseItem(
        phraseEn: 'आपको बाज़ार से क्या चाहिए?',
        meaningMl: 'Aapko baazaar se kya chahiye? — നിങ്ങൾക്ക് മാർക്കറ്റിൽ നിന്ന് എന്താണ് വേണ്ടത്?',
        meaningTa: 'Aapko baazaar se kya chahiye? — சந்தையிலிருந்து என்ன வேண்டும்?',
        meaningHi: 'Aapko baazaar se kya chahiye? — What do you want from the market?',
        meaningKn: 'Aapko baazaar se kya chahiye? — ಮಾರುಕಟ್ಟೆಯಿಂದ ಏನು ಬೇಕು?',
        anchorWord: 'क्या',
        tip: '"क्या" in the middle = What!',
      ),
      UsefulPhraseItem(
        phraseEn: 'मेरे तीन भाई हैं',
        meaningMl: 'Mere teen bhai hain — എനിക്ക് മൂന്ന് സഹോദരന്മാരുണ്ട്',
        meaningTa: 'Mere teen bhai hain — எனக்கு மூன்று சகோதரர்கள் உள்ளனர்',
        meaningHi: 'Mere teen bhai hain — I have three brothers',
        meaningKn: 'Mere teen bhai hain — ನನಗೆ ಮೂವರು ಸಹೋದರರಿದ್ದಾರೆ',
        anchorWord: 'तीन',
        tip: 'Combine Numbers 1–10 with family words!',
      ),
      UsefulPhraseItem(
        phraseEn: 'मुख्य दफ़्तर कहाँ है?',
        meaningMl: 'Mukhya daftar kahaan hai? — പ്രധാന ഓഫീസ് എവിടെയാണ്?',
        meaningTa: 'Mukhya daftar kahaan hai? — தலைமை அலுவலகம் எங்கே?',
        meaningHi: 'Mukhya daftar kahaan hai? — Where is the main office?',
        meaningKn: 'Mukhya daftar kahaan hai? — ಮುಖ್ಯ ಕಚೇರಿ ಎಲ್ಲಿದೆ?',
        anchorWord: 'कहाँ',
        tip: '"कहाँ" (Kahaan) = Where?',
      ),
    ],
  );

  /// 6️⃣ Hindi Reading Room Passages (Step 6 — 5 Rich Day 2 Stories)
  static const List<Map<String, dynamic>> day2ReadingPassages = [
    {
      'part': 1,
      'title': 'मेरा खुशहाल परिवार (My Happy Family) 👨‍👩‍👧‍👦',
      'bannerEmoji': '🏡 👨‍👩‍👧‍👦 ❤️',
      'paragraphEn':
          'मैं अपने परिवार के साथ एक सुंदर घर में रहता हूँ। मेरे पिताजी इंजीनियर हैं और मेरी माँ शिक्षिका हैं। मेरे एक भाई और दो बहनें हैं। हर सुबह हम मेज़ के पास बैठते हैं और गरम चाय पीते हैं।\n'
              '(Main apne parivaar ke saath ek sundar ghar mein rehta hoon. Mere pitaji engineer hain aur meri maa shikshika hain. Har subah hum mez ke paas baithte hain aur garam chai peete hain.)\n'
              'മലയാളം: ഞാൻ എന്റെ കുടുംബത്തോടൊപ്പം മനോഹരമായ വീട്ടിൽ താമസിക്കുന്നു. അച്ഛൻ എഞ്ചിനീയറും അമ്മ അധ്യാപികയുമാണ്. എല്ലാ ദിവസവും രാവിലെ ഞങ്ങൾ മേശയ്ക്ക് ചുറ്റും ഇരുന്ന് ചായ കുടിക്കുന്നു.',
      'readAloudTarget': 'Main apne parivaar ke saath rehta hoon. Mere pitaji engineer hain.',
    },
    {
      'part': 2,
      'title': 'दफ़्तर में एक दिन (A Day at the Office) 💼',
      'bannerEmoji': '💼 💻 ☕',
      'paragraphEn':
          'मेरे पिताजी सुबह आठ बजे दफ़्तर जाते हैं। उनकी मेज़ पर एक फोन, एक लैपटॉप और तीन कलम हैं। वे मन लगाकर काम करते हैं और दोपहर को दोस्तों के साथ खाना खाते हैं।\n'
              '(Mere pitaji subah aath baje daftar jaate hain. Unki mez par ek phone aur teen kalam hain. Ve man lagaakar kaam karte hain.)\n'
              'മലയാളം: എന്റെ അച്ഛൻ രാവിലെ 8 മണിക്ക് ഓഫീസിൽ പോകുന്നു. അദ്ദേഹത്തിന്റെ മേശപ്പുറത്ത് ഫോണും ലാപ്ടോപ്പും മൂന്ന് പേനകളുമുണ്ട്.',
      'readAloudTarget': 'Mere pitaji subah aath baje daftar jaate hain. Unki mez par phone hai.',
    },
    {
      'part': 3,
      'title': 'रोज़मर्रा की ज़िंदगी में गिनती (Numbers in Daily Life) 🔢',
      'bannerEmoji': '🔢 🛍️ 🍎',
      'paragraphEn':
          'बाज़ार में गिनती बहुत ज़रूरी है। जब हम फल खरीदते हैं तो कहते हैं: "मुझे पाँच सेब और चार संतरे दीजिए।" एक सप्ताह में सात दिन होते हैं और एक हाथ में पाँच उँगलियाँ!\n'
              '(Baazaar mein ginti bahut zaroori hai. Mujhe paanch seb aur chaar santare dijiye. Ek saptah mein saat din hote hain!)\n'
              'മലയാളം: മാർക്കറ്റിൽ അക്കങ്ങൾ വളരെ പ്രധാനമാണ്. ആഴ്ചയിൽ ഏഴ് ദിവസങ്ങളുണ്ട്, കൈയിൽ അഞ്ച് വിരലുകളുണ്ട്.',
      'readAloudTarget': 'Baazaar mein ginti bahut zaroori hai. Ek saptah mein saat din hote hain.',
    },
    {
      'part': 4,
      'title': 'स्कूल का रास्ता (On the Way to School) 🚗',
      'bannerEmoji': '🚗 🏫 📖',
      'paragraphEn':
          'मेरी बहन लाल गाड़ी से स्कूल जाती है। स्कूल बहुत साफ है और उसमें दस बड़े कमरे हैं। वह खिड़की खोलती है ताकि ताज़ी हवा आए। सुबह पढ़ाई करना बहुत अच्छा लगता है!\n'
              '(Meri behan laal gaadi se school jaati hai. School mein das bade kamre hain. Woh khidki kholti hai taaki taazi hawa aaye.)\n'
              'മലയാളം: എന്റെ സഹോദരി ചുവന്ന കാറിൽ സ്കൂളിലേക്ക് പോകുന്നു. സ്കൂളിൽ പത്ത് വലിയ ക്ലാസ് മുറികളുണ്ട്.',
      'readAloudTarget': 'Meri behan gaadi se school jaati hai. School mein das kamre hain.',
    },
    {
      'part': 5,
      'title': 'शाम की चाय और आराम (Tea & Rest Time) 🍵',
      'bannerEmoji': '🍵 🌅 ✨',
      'paragraphEn':
          'काम और पढ़ाई के बाद हम सब घर लौटते हैं। हम फोन को अलग रखते हैं और साथ बैठकर गरम चाय पीते हैं। हम प्यारी बातें करते हैं और इस अच्छे दिन के लिए धन्यवाद कहते हैं।\n'
              '(Kaam aur padhai ke baad hum sab ghar laut-te hain. Hum saath baithkar garam chai peete hain aur pyaari baatein karte hain.)\n'
              'മലയാളം: ജോലിയും പഠനവും കഴിഞ്ഞ് ഞങ്ങൾ എല്ലാവരും വീട്ടിൽ തിരിച്ചെത്തുന്നു. ഒരുമിച്ചിരുന്ന് ചൂടുള്ള ചായ കുടിക്കുന്നു.',
      'readAloudTarget': 'Kaam ke baad hum ghar laut-te hain aur chai peete hain.',
    },
  ];

  /// 7️⃣ Hindi Verb Timeline Items (Step 7 — 8 Fresh Day 2 Verbs)
  static const List<VerbTimelineItem> day2VerbTimelines = [
    VerbTimelineItem(
      id: 211,
      baseVerb: 'काम करना',
      meaningMl: 'ജോലി ചെയ്യുക (To work — Kaam karna)',
      past: 'काम किया',
      present: 'काम करता हूँ',
      future: 'काम करूँगा',
      pastSentence: 'मैंने दफ़्तर में काम किया (Maine daftar mein kaam kiya)',
      presentSentence: 'मैं दफ़्तर में काम करता हूँ (Main daftar mein kaam karta hoon)',
      futureSentence: 'मैं कल काम करूँगा (Main kal kaam karunga)',
      rhythmChant: 'काम किया → काम करता हूँ → काम करूँगा',
      grammarTrapMl: 'Past: काम किया • Present: काम करता हूँ • Future: काम करूँगा',
    ),
    VerbTimelineItem(
      id: 212,
      baseVerb: 'सीखना',
      meaningMl: 'പഠിക്കുക (To learn — Seekhna)',
      past: 'सीखा',
      present: 'सीखता हूँ',
      future: 'सीखूँगा',
      pastSentence: 'मैंने हिंदी सीखी (Maine Hindi seekhi)',
      presentSentence: 'मैं हिंदी सीखता हूँ (Main Hindi seekhta hoon)',
      futureSentence: 'मैं कल नया पाठ सीखूँगा (Main kal naya paath seekhunga)',
      rhythmChant: 'सीखा → सीखता हूँ → सीखूँगा',
      grammarTrapMl: 'Past: सीखा • Present: सीखता हूँ • Future: सीखूँगा',
    ),
    VerbTimelineItem(
      id: 213,
      baseVerb: 'बैठना',
      meaningMl: 'ഇരിക്കുക (To sit — Baithna)',
      past: 'बैठा',
      present: 'बैठता हूँ',
      future: 'बैठूँगा',
      pastSentence: 'वह कुर्सी पर बैठा (Woh kursi par baitha)',
      presentSentence: 'मैं मेज़ के पास बैठता हूँ (Main mez ke paas baithta hoon)',
      futureSentence: 'मैं यहाँ बैठूँगा (Main yahaan baithunga)',
      rhythmChant: 'बैठा → बैठता हूँ → बैठूँगा',
      grammarTrapMl: 'Past: बैठा • Present: बैठता हूँ • Future: बैठूँगा',
    ),
    VerbTimelineItem(
      id: 214,
      baseVerb: 'लिखना',
      meaningMl: 'എഴുതുക (To write — Likhna)',
      past: 'लिखा',
      present: 'लिखता हूँ',
      future: 'लिखूँगा',
      pastSentence: 'मैंने पत्र लिखा (Maine patra likha)',
      presentSentence: 'मैं कलम से लिखता हूँ (Main kalam se likhta hoon)',
      futureSentence: 'मैं अभी लिखूँगा (Main abhi likhunga)',
      rhythmChant: 'लिखा → लिखता हूँ → लिखूँगा',
      grammarTrapMl: 'Past: लिखा • Present: लिखता हूँ • Future: लिखूँगा',
    ),
    VerbTimelineItem(
      id: 215,
      baseVerb: 'खोलना',
      meaningMl: 'തുറക്കുക (To open — Kholna)',
      past: 'खोला',
      present: 'खोलता हूँ',
      future: 'खोलूँगा',
      pastSentence: 'मैंने दरवाज़ा खोला (Maine darwaaza khola)',
      presentSentence: 'मैं खिड़की खोलता हूँ (Main khidki kholta hoon)',
      futureSentence: 'मैं दरवाज़ा खोलूँगा (Main darwaaza kholunga)',
      rhythmChant: 'खोला → खोलता हूँ → खोलूँगा',
      grammarTrapMl: 'Past: खोला • Present: खोलता हूँ • Future: खोलूँगा',
    ),
    VerbTimelineItem(
      id: 216,
      baseVerb: 'खरीदना',
      meaningMl: 'വാങ്ങുക (To buy — Khareedna)',
      past: 'खरीदा',
      present: 'खरीदता हूँ',
      future: 'खरीदूँगा',
      pastSentence: 'मैंने नया फोन खरीदा (Maine naya phone khareeda)',
      presentSentence: 'मैं बाज़ार से फल खरीदता हूँ',
      futureSentence: 'मैं कल किताब खरीदूँगा',
      rhythmChant: 'खरीदा → खरीदता हूँ → खरीदूँगा',
      grammarTrapMl: 'Past: खरीदा • Present: खरीदता हूँ • Future: खरीदूँगा',
    ),
    VerbTimelineItem(
      id: 217,
      baseVerb: 'चलाना',
      meaningMl: 'ഓടിക്കുക (To drive — Chalaana)',
      past: 'चलाया',
      present: 'चलाता हूँ',
      future: 'चलाऊँगा',
      pastSentence: 'उसने गाड़ी चलाई (Usne gaadi chalaayi)',
      presentSentence: 'मैं गाड़ी चलाता हूँ (Main gaadi chalaata hoon)',
      futureSentence: 'मैं कल गाड़ी चलाऊँगा',
      rhythmChant: 'चलाया → चलाता हूँ → चलाऊँगा',
      grammarTrapMl: 'Past: चलाया • Present: चलाता हूँ • Future: चलाऊँगा',
    ),
    VerbTimelineItem(
      id: 218,
      baseVerb: 'रहना',
      meaningMl: 'താമസിക്കുക (To live / stay — Rehna)',
      past: 'रहा',
      present: 'रहता हूँ',
      future: 'रहूँगा',
      pastSentence: 'मैं दिल्ली में रहा (Main Dilli mein raha)',
      presentSentence: 'मैं परिवार के साथ रहता हूँ',
      futureSentence: 'मैं यहीं रहूँगा',
      rhythmChant: 'रहा → रहता हूँ → रहूँगा',
      grammarTrapMl: 'Past: रहा • Present: रहता हूँ • Future: रहूँगा',
    ),
  ];

  /// 8️⃣ Day 2 Chat Reply Scenarios (Step 8)
  static const List<ChatReplyScenario> day2ChatReplyScenarios = [
    ChatReplyScenario(
      id: 311,
      avatarPrompt: 'आप अभी क्या कर रहे हैं? (Aap abhi kya kar rahe hain?)',
      avatarPromptMl: 'നിങ്ങൾ ഇപ്പോൾ എന്താണ് ചെയ്യുന്നത്?',
      expectedReply: 'मैं हिंदी सीख रहा हूँ',
      expectedReplyMl: 'Main Hindi seekh raha hoon — ഞാൻ ഹിന്ദി പഠിക്കുകയാണ്',
      wordBank: ['मैं', 'हिंदी', 'सीख', 'रहा हूँ'],
      topicTag: 'Study',
    ),
    ChatReplyScenario(
      id: 312,
      avatarPrompt: 'आप कहाँ काम करते हैं? (Aap kahaan kaam karte hain?)',
      avatarPromptMl: 'നിങ്ങൾ എവിടെയാണ് ജോലി ചെയ്യുന്നത്?',
      expectedReply: 'मैं दफ़्तर में काम करता हूँ',
      expectedReplyMl: 'Main daftar mein kaam karta hoon — ഞാൻ ഓഫീസിൽ ജോലി ചെയ്യുന്നു',
      wordBank: ['मैं', 'दफ़्तर में', 'काम करता हूँ'],
      topicTag: 'Work',
    ),
    ChatReplyScenario(
      id: 313,
      avatarPrompt: 'क्या आपके पास फोन है? (Kya aapke paas phone hai?)',
      avatarPromptMl: 'നിങ്ങളുടെ കയ്യിൽ ഫോൺ ഉണ്ടോ?',
      expectedReply: 'हाँ मेरे पास फोन है',
      expectedReplyMl: 'Haan mere paas phone hai — അതെ, എന്റെ കയ്യിൽ ഫോൺ ഉണ്ട്',
      wordBank: ['हाँ', 'मेरे पास', 'फोन', 'है'],
      topicTag: 'Objects',
    ),
    ChatReplyScenario(
      id: 314,
      avatarPrompt: 'आपके कितने भाई हैं? (Aapke kitne bhai hain?)',
      avatarPromptMl: 'നിങ്ങൾക്ക് എത്ര സഹോദരന്മാരുണ്ട്?',
      expectedReply: 'मेरे दो भाई हैं',
      expectedReplyMl: 'Mere do bhai hain — എനിക്ക് രണ്ട് സഹോദരന്മാരുണ്ട്',
      wordBank: ['मेरे', 'दो', 'भाई', 'हैं'],
      topicTag: 'Family',
    ),
    ChatReplyScenario(
      id: 315,
      avatarPrompt: 'आपको क्या पीना है? (Aapko kya peena hai?)',
      avatarPromptMl: 'നിങ്ങൾക്ക് എന്താണ് കുടിക്കാൻ വേണ്ടത്?',
      expectedReply: 'मुझे एक कप कॉफ़ी चाहिए',
      expectedReplyMl: 'Mujhe ek cup coffee chahiye — എനിക്ക് ഒരു കപ്പ് കാപ്പി വേണം',
      wordBank: ['मुझे', 'एक कप', 'कॉफ़ी', 'चाहिए'],
      topicTag: 'Café',
    ),
    ChatReplyScenario(
      id: 316,
      avatarPrompt: 'गाड़ी कहाँ है? (Gaadi kahaan hai?)',
      avatarPromptMl: 'കാർ എവിടെയാണ്?',
      expectedReply: 'घर के बाहर है',
      expectedReplyMl: 'Ghar ke baahar hai — വീടിന് പുറത്താണ്',
      wordBank: ['घर के', 'बाहर', 'है'],
      topicTag: 'Location',
    ),
  ];

  /// 9️⃣ Day 2 Negative Sentence Rounds (Step 9)
  static const List<NegativeSentenceRound> day2NegativeRounds = [
    NegativeSentenceRound(
      id: 411,
      positiveSentence: 'मेरे पास गाड़ी है (Mere paas gaadi hai)',
      positiveSentenceMl: 'എനിക്ക് കാറുണ്ട്',
      negativeSentence: 'मेरे पास गाड़ी नहीं है',
      negativeSentenceMl: 'Mere paas gaadi nahin hai — എനിക്ക് കാറില്ല',
      ruleTipEn: 'Put "नहीं" (nahin) right before "है" to say "do not have".',
      ruleTipMl: '"है" യ്ക്ക് മുമ്പ് "नहीं" ചേർത്താൽ "ഇല്ല" എന്നാകും!',
      wordBank: ['मेरे पास', 'गाड़ी', 'नहीं', 'है'],
    ),
    NegativeSentenceRound(
      id: 412,
      positiveSentence: 'मैं आज काम करता हूँ (Main aaj kaam karta hoon)',
      positiveSentenceMl: 'ഞാൻ ഇന്ന് ജോലി ചെയ്യുന്നു',
      negativeSentence: 'मैं आज काम नहीं करता हूँ',
      negativeSentenceMl: 'Main aaj kaam nahin karta hoon — ഞാൻ ഇന്ന് ജോലി ചെയ്യുന്നില്ല',
      ruleTipEn: 'Put "नहीं" before the verb "करता हूँ".',
      ruleTipMl: '"काम नहीं करता हूँ" = ജോലി ചെയ്യുന്നില്ല.',
      wordBank: ['मैं आज', 'काम', 'नहीं', 'करता हूँ'],
    ),
    NegativeSentenceRound(
      id: 413,
      positiveSentence: 'दरवाज़ा खुला है (Darwaaza khula hai)',
      positiveSentenceMl: 'വാതിൽ തുറന്നിരിക്കുന്നു',
      negativeSentence: 'दरवाज़ा खुला नहीं है',
      negativeSentenceMl: 'Darwaaza khula nahin hai — വാതിൽ തുറന്നിട്ടില്ല',
      ruleTipEn: 'Put "नहीं" before "है".',
      ruleTipMl: '"വാതിൽ തുറന്നിട്ടില്ല" എന്ന് പറയാൻ "नहीं है" ചേർക്കൂ.',
      wordBank: ['दरवाज़ा', 'खुला', 'नहीं', 'है'],
    ),
    NegativeSentenceRound(
      id: 414,
      positiveSentence: 'बाज़ार दूर है (Baazaar door hai)',
      positiveSentenceMl: 'മാർക്കറ്റ് ദൂരെയാണ്',
      negativeSentence: 'बाज़ार दूर नहीं है',
      negativeSentenceMl: 'Baazaar door nahin hai — മാർക്കറ്റ് ദൂരെയല്ല',
      ruleTipEn: '"नहीं है" negates "is far".',
      ruleTipMl: '"नहीं है" ചേർത്ത് "ദൂരെയല്ല" എന്ന് പറയാം.',
      wordBank: ['बाज़ार', 'दूर', 'नहीं', 'है'],
    ),
  ];

  /// 🔟 Day 2 Mini Speech Topics (Step 10)
  static const List<MiniSpeechTopic> day2MiniSpeechTopics = [
    MiniSpeechTopic(
      id: 511,
      title: 'मेरा परिवार (My Family)',
      emoji: '👨‍👩‍👧‍👦',
      passageEn: 'मेरा परिवार बहुत खुशहाल है। मेरे पिताजी इंजीनियर हैं और मेरी माँ शिक्षिका हैं।\n(Mera parivaar bahut khushhaal hai. Mere pitaji engineer hain aur meri maa shikshika hain.)',
      passageMl: 'എന്റെ കുടുംബം വളരെ സന്തോഷമുള്ളതാണ്. അച്ഛൻ എഞ്ചിനീയറും അമ്മ അധ്യാപികയുമാണ്.',
      speechTipEn: 'Use "मेरे" (Mere) / "मेरी" (Meri) for family members.',
      speechTipMl: 'കുടുംബാംഗങ്ങളെ കുറിച്ച് പറയാൻ "मेरे / मेरी" ഉപയോഗിക്കൂ.',
    ),
    MiniSpeechTopic(
      id: 512,
      title: 'मेरा काम और समय (My Work & Time)',
      emoji: '💼',
      passageEn: 'मैं सुबह आठ बजे दफ़्तर जाता हूँ और मन लगाकर काम करता हूँ।\n(Main subah aath baje daftar jaata hoon aur man lagaakar kaam karta hoon.)',
      passageMl: 'ഞാൻ രാവിലെ 8 മണിക്ക് ഓഫീസിൽ പോകുന്നു, മനസ്സിരുത്തി ജോലി ചെയ്യുന്നു.',
      speechTipEn: 'Practice saying times using numbers 1–10 + बजे!',
      speechTipMl: '1 മുതൽ 10 വരെയുള്ള അക്കങ്ങൾ വെച്ച് സമയം പറയാൻ ശീലിക്കൂ!',
    ),
    MiniSpeechTopic(
      id: 513,
      title: 'मेरी मेज़ की चीज़ें (My Desk Items)',
      emoji: '🖊️',
      passageEn: 'मेज़ पर दो कलम, तीन किताबें और एक नया फोन है।\n(Mez par do kalam, teen kitaabein aur ek naya phone hai.)',
      passageMl: 'മേശപ്പുറത്ത് രണ്ട് പേനകളും മൂന്ന് പുസ്തകങ്ങളും ഒരു പുതിയ ഫോണുമുണ്ട്.',
      speechTipEn: '"मेज़ पर" (Mez par) means "On the table".',
      speechTipMl: '"മേശപ്പുറത്ത്" എന്ന് പറയാൻ "मेज़ पर" ഉപയോഗിക്കുക.',
    ),
  ];

  /// 1️⃣1️⃣ Day 2 Grammar Timeline Items (Step 13)
  static const List<VerbTimelineItem> day2GrammarTimelines = day2VerbTimelines;

  /// 🔐 Day 2 Secret Code & 10 Fresh Drills
  static const SecretKeyMnemonic day2SecretKey = SecretKeyMnemonic(
    day: 2,
    code: 'ता हूँ / ती हूँ  +  मेरे पास है',
    topic: 'Present Habit Key & Possession (Have)',
    breakdown: 'मैं [Verb]ता हूँ (Male) • मैं [Verb]ती हूँ (Female) • मेरे पास [X] है (I have X)',
    exampleEn: 'मेरे पास कलम है, और मैं लिखता हूँ!  (Mere paas kalam hai, aur main likhta hoon!)',
    tipMl: '"ता हूँ / ती हूँ" എന്നതും "मेरे पास है" എന്നതും പഠിച്ചാൽ Day 2 ഫുൾ ഈസി!',
    color: Color(0xFF38BDF8),
  );

  static const List<({String q, List<String> opts, int ans})> day2SecretDrills = [
    (q: '1. Which Hindi number means "Five (5)"?', opts: ['पाँच (Paanch)', 'एक (Ek)', 'दस (Das)', 'सात (Saat)'], ans: 0),
    (q: '2. How do you say "I have a car" in Hindi?', opts: ['मेरे पास गाड़ी है', 'नहीं गाड़ी', 'मैं गाड़ी', 'कौन गाड़ी'], ans: 0),
    (q: '3. How do you say "I work" (Male) in Present Tense?', opts: ['मैं काम करता हूँ', 'मैंने काम किया', 'मैं काम करूँगा', 'काम नहीं'], ans: 0),
    (q: '4. What does "आप क्या कर रहे हैं?" mean?', opts: ['What are you doing?', 'Where is the office?', 'How many pens?', 'Who is he?'], ans: 0),
    (q: '5. How do you say "I do not have"?', opts: ['मेरे पास नहीं है', 'हाँ मेरे पास', 'क्या मेरे पास', 'कब है'], ans: 0),
    (q: '6. What does "पिताजी दफ़्तर में हैं" mean?', opts: ['Father is in the office', 'Mother cooks food', 'Brother drives a car', 'I drink coffee'], ans: 0),
    (q: '7. Which number comes after तीन (3)?', opts: ['चार (4)', 'दो (2)', 'छह (6)', 'नौ (9)'], ans: 0),
    (q: '8. What does "दरवाज़ा" (Darwaaza) mean?', opts: ['Door', 'Table', 'Pen', 'Bread'], ans: 0),
    (q: '9. What does "चाय" (Chai) mean?', opts: ['Tea', 'Coffee', 'Water', 'Market'], ans: 0),
    (q: '10. Which Secret Code unlocks Day 2?', opts: ['ता हूँ / ती हूँ + मेरे पास है', 'A.B.C', 'X.Y.Z', 'P.S.C'], ans: 0),
  ];

  /// 1️⃣2️⃣ Day 2 Hindi House Attack Questions (5 Fresh Questions)
  static const List<HouseShieldQuestion> day2HouseAttackQuestions = [
    HouseShieldQuestion(
      id: 'hi2_atk_1',
      question: 'What is the Hindi word for "Ten (10)"?',
      options: ['दस (Das)', 'आठ (Aath)', 'छह (Chhah)', 'एक (Ek)'],
      correctIndex: 0,
      explanation: 'दस (Das) = 10.',
      category: 'vocab',
      trapType: 'vocab_gate',
      gameFormat: 'chat_reply',
    ),
    HouseShieldQuestion(
      id: 'hi2_atk_2',
      question: 'How do you say "I have a pen" in Hindi?',
      options: ['मेरे पास कलम है', 'नहीं कलम', 'क्या कलम', 'कहाँ कलम'],
      correctIndex: 0,
      explanation: 'मेरे पास (Mere paas) means "I have".',
      category: 'grammar',
      trapType: 'grammar_sentry',
      gameFormat: 'sentence_builder',
    ),
    HouseShieldQuestion(
      id: 'hi2_atk_3',
      question: 'Choose "I learn" (Present Tense):',
      options: ['मैं सीखता हूँ', 'मैंने सीखा', 'मैं सीखूँगा', 'सीख नहीं'],
      correctIndex: 0,
      explanation: '"ता हूँ / ती हूँ" marks Present Habit in Hindi.',
      category: 'tense',
      trapType: 'tense_fortress',
      gameFormat: 'verb_timeline',
    ),
    HouseShieldQuestion(
      id: 'hi2_atk_4',
      question: 'Negate "मेरे पास गाड़ी है" (I have a car):',
      options: ['मेरे पास गाड़ी नहीं है', 'मेरे पास गाड़ी हाँ है', 'मेरे पास गाड़ी कब है', 'मेरे पास गाड़ी कौन है'],
      correctIndex: 0,
      explanation: 'Put नहीं (nahin) before है (hai).',
      category: 'negative',
      trapType: 'negative_trap',
      gameFormat: 'negative_builder',
    ),
    HouseShieldQuestion(
      id: 'hi2_atk_5',
      question: 'What does "दफ़्तर" (Daftar) mean?',
      options: ['Office', 'School', 'Door', 'Window'],
      correctIndex: 0,
      explanation: 'दफ़्तर (Daftar) = Office!',
      category: 'vocab',
      trapType: 'vocab_gate',
      gameFormat: 'chat_reply',
    ),
  ];
}
