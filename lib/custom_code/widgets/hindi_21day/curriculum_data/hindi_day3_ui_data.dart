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

/// 🇮🇳 Hindi Day 3 Curriculum Adapter (100% Fresh Content)
/// Focus: Asking Names & Questions (क्या / कहाँ / कौन / कब), Polite Requests (कृपया), Directions & Places.
class HindiDay3UiData {
  /// 1️⃣ Day 3 Core Question & Direction Words (Step 1 — Spelling Master)
  static const List<EssentialWordModel> day3SpellingWords = [
    EssentialWordModel(
      word: 'क्या',
      phonetic: 'kya  •  /kyaa/',
      color: Color(0xFF10B981),
      meaningMl: 'എന്ത് / ആണോ (What)',
      hindiMeaning: 'क्या (What)',
      tamilMeaning: 'என்ன',
      teluguMeaning: 'ఏమిటి',
      kannadaMeaning: 'ಏನು',
      exampleSentence: 'Aapka naam kya hai? (What is your name?)',
    ),
    EssentialWordModel(
      word: 'कहाँ',
      phonetic: 'kahaan  •  /ka-haan/',
      color: Color(0xFF38BDF8),
      meaningMl: 'എവിടെ (Where)',
      hindiMeaning: 'कहाँ (Where)',
      tamilMeaning: 'எங்கே',
      teluguMeaning: 'ఎక్కడ',
      kannadaMeaning: 'ಎಲ್ಲಿ',
      exampleSentence: 'Railway station kahaan hai? (Where is the railway station?)',
    ),
    EssentialWordModel(
      word: 'कौन',
      phonetic: 'kaun  •  /kaun/',
      color: Color(0xFFA855F7),
      meaningMl: 'ആര് (Who)',
      hindiMeaning: 'कौन (Who)',
      tamilMeaning: 'யார்',
      teluguMeaning: 'ఎవరు',
      kannadaMeaning: 'ಯಾರು',
      exampleSentence: 'Darwaaze par kaun hai? (Who is at the door?)',
    ),
    EssentialWordModel(
      word: 'कब',
      phonetic: 'kab  •  /kab/',
      color: Color(0xFFF59E0B),
      meaningMl: 'എപ്പോൾ (When)',
      hindiMeaning: 'कब (When)',
      tamilMeaning: 'எப்போது',
      teluguMeaning: 'ఎప్పుడు',
      kannadaMeaning: 'ಯಾವಾಗ',
      exampleSentence: 'Train kab aayegi? (When will the train arrive?)',
    ),
    EssentialWordModel(
      word: 'कृपया',
      phonetic: 'kripya  •  /krip-yaa/',
      color: Color(0xFFEC4899),
      meaningMl: 'ദയവായി (Please)',
      hindiMeaning: 'कृपया (Please)',
      tamilMeaning: 'தயவுசெய்து',
      teluguMeaning: 'దయచేసి',
      kannadaMeaning: 'ದಯವಿಟ್ಟು',
      exampleSentence: 'Kripya mujhe raasta bataiye (Please tell me the way).',
    ),
    EssentialWordModel(
      word: 'यहाँ',
      phonetic: 'yahaan  •  /ya-haan/',
      color: Color(0xFF06B6D4),
      meaningMl: 'ഇവിടെ (Here)',
      hindiMeaning: 'यहाँ (Here)',
      tamilMeaning: 'இங்கே',
      teluguMeaning: 'ఇక్కడ',
      kannadaMeaning: 'ఇಲ್ಲಿ',
      exampleSentence: 'Kripya yahaan baithiye (Please sit here).',
    ),
    EssentialWordModel(
      word: 'वहाँ',
      phonetic: 'wahaan  •  /wa-haan/',
      color: Color(0xFF3B82F6),
      meaningMl: 'അവിടെ (There)',
      hindiMeaning: 'वहाँ (There)',
      tamilMeaning: 'அங்கே',
      teluguMeaning: 'అక్కడ',
      kannadaMeaning: 'ಅಲ್ಲಿ',
      exampleSentence: 'Mera ghar wahaan hai (My house is there).',
    ),
    EssentialWordModel(
      word: 'सीधे',
      phonetic: 'seedhe  •  /see-dhe/',
      color: Color(0xFFEF4444),
      meaningMl: 'നേരെ (Straight)',
      hindiMeaning: 'सीधे (Straight)',
      tamilMeaning: 'நேராக',
      teluguMeaning: 'నేరుగా',
      kannadaMeaning: 'ನೇರವಾಗಿ',
      exampleSentence: 'Aage seedhe jaaiye (Go straight ahead).',
    ),
  ];

  /// 2️⃣ Day 3 Sentence Builder Rounds (Step 2)
  static const List<SentenceChallengeRound> day3SentenceRounds = [
    SentenceChallengeRound(
      id: 301,
      sentence: 'आपका नाम क्या है',
      translationMl: 'Aapka naam kya hai? — നിങ്ങളുടെ പേരെന്താണ്?',
      translationHi: 'आपका नाम क्या है — What is your name?',
      translationTa: 'Aapka naam kya hai — உங்கள் பெயர் என்ன?',
      hint: 'Aapka naam kya hai — What is your name?',
      tiles: [
        SentenceTileData(id: 'hd3_1_1', word: 'आपका नाम', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd3_1_2', word: 'क्या', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd3_1_3', word: 'है', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 302,
      sentence: 'मेरा नाम राहुल है',
      translationMl: 'Mera naam Rahul hai — എന്റെ പേര് രാഹുൽ എന്നാണ്',
      translationHi: 'Mera naam Rahul hai — My name is Rahul',
      translationTa: 'Mera naam Rahul hai — என் பெயர் ராகுல்',
      hint: 'Mera naam Rahul hai — My name is Rahul',
      tiles: [
        SentenceTileData(id: 'hd3_2_1', word: 'मेरा नाम', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd3_2_2', word: 'राहुल', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd3_2_3', word: 'है', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 303,
      sentence: 'बस स्टॉप कहाँ है',
      translationMl: 'Bus stop kahaan hai? — ബസ് സ്റ്റോപ്പ് എവിടെയാണ്?',
      translationHi: 'Bus stop kahaan hai — Where is the bus stop?',
      translationTa: 'Bus stop kahaan hai — பேருந்து நிறுத்தம் எங்கே உள்ளது?',
      hint: 'Bus stop kahaan hai — Where is the bus stop?',
      tiles: [
        SentenceTileData(id: 'hd3_3_1', word: 'बस स्टॉप', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd3_3_2', word: 'कहाँ', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd3_3_3', word: 'है', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 304,
      sentence: 'कृपया धीरे बोलिए',
      translationMl: 'Kripya dheere boliye — ദയവായി പതുക്കെ സംസാരിക്കൂ',
      translationHi: 'Kripya dheere boliye — Please speak slowly',
      translationTa: 'Kripya dheere boliye — தயவுசெய்து மெதுவாக பேசுங்கள்',
      hint: 'Kripya dheere boliye — Please speak slowly',
      tiles: [
        SentenceTileData(id: 'hd3_4_1', word: 'कृपया', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd3_4_2', word: 'धीरे', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd3_4_3', word: 'बोलिए', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 305,
      sentence: 'आगे सीधे जाइए',
      translationMl: 'Aage seedhe jaaiye — മുന്നോട്ട് നേരെ പോകൂ',
      translationHi: 'Aage seedhe jaaiye — Go straight ahead',
      translationTa: 'Aage seedhe jaaiye — நேராக முன்னால் செல்லுங்கள்',
      hint: 'Aage seedhe jaaiye — Go straight ahead',
      tiles: [
        SentenceTileData(id: 'hd3_5_1', word: 'आगे', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd3_5_2', word: 'सीधे', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'hd3_5_3', word: 'जाइए', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 306,
      sentence: 'आप कहाँ से हैं',
      translationMl: 'Aap kahaan se hain? — നിങ്ങൾ എവിടെ നിന്നാണ്?',
      translationHi: 'Aap kahaan se hain — Where are you from?',
      translationTa: 'Aap kahaan se hain — நீங்கள் எங்கிருந்து வருகிறீர்கள்?',
      hint: 'Aap kahaan se hain — Where are you from?',
      tiles: [
        SentenceTileData(id: 'hd3_6_1', word: 'आप', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'hd3_6_2', word: 'कहाँ से', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'hd3_6_3', word: 'हैं', colorType: SentenceTileColor.magenta),
      ],
    ),
  ];

  /// 3️⃣ Day 3 Vocabulary Checkpoints (Step 3)
  static const List<Map<String, String>> day3VocabCheckpoints = [
    {'word': 'नाम', 'meaningEn': 'Naam — Name', 'meaningMl': 'പേര് (Name)'},
    {'word': 'रास्ता', 'meaningEn': 'Raasta — Way / Road', 'meaningMl': 'വഴി (Way / Road)'},
    {'word': 'दाएँ', 'meaningEn': 'Daayein — Right', 'meaningMl': 'വലത്തോട്ട് (Right)'},
    {'word': 'बाएँ', 'meaningEn': 'Baayein — Left', 'meaningMl': 'ഇടത്തോട്ട് (Left)'},
    {'word': 'पास', 'meaningEn': 'Paas — Near', 'meaningMl': 'അടുത്ത് (Near)'},
    {'word': 'दूर', 'meaningEn': 'Door — Far', 'meaningMl': 'ദൂരെ (Far)'},
    {'word': 'अंदर', 'meaningEn': 'Andar — Inside', 'meaningMl': 'അകത്ത് (Inside)'},
    {'word': 'बाहर', 'meaningEn': 'Baahar — Outside', 'meaningMl': 'പുറത്ത് (Outside)'},
  ];

  /// 4️⃣ Day 3 Spoken Hindi Simulator Plan (Step 4)
  static const DaySpokenSimulatorPlan day3SpokenPlan = DaySpokenSimulatorPlan(
    day: 3,
    topicTitle: 'Names, Questions & Directions 🗺️',
    topicTitleMl: 'പേര് ചോദിക്കാനും വഴി ചോദിക്കാനും പഠിക്കാം!',
    scenarioContext: 'Practice asking names, places, and polite travel directions in Hindi!',
    exchanges: [
      SpokenDialogueExchange(
        stepIndex: 1,
        avatarPrompt: 'नमस्ते! आपका शुभ नाम क्या है? (Namaste! Aapka shubh naam kya hai?)',
        avatarPromptMl: 'നമസ്കാരം! നിങ്ങളുടെ പേരെന്താണ്?',
        responseOptions: [
          'मेरा नाम अरुण है (Mera naam Arun hai)',
          'बाज़ार दूर है (Baazaar door hai)',
          'पाँच रुपये (Paanch rupaye)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Answer "Aapka naam kya hai?" with "Mera naam [Name] hai."',
      ),
      SpokenDialogueExchange(
        stepIndex: 2,
        avatarPrompt: 'आप कहाँ से हैं? (Aap kahaan se hain?)',
        avatarPromptMl: 'നിങ്ങൾ എവിടെ നിന്നാണ്?',
        responseOptions: [
          'मैं केरल से हूँ (Main Kerala se hoon)',
          'कृपया पानी दीजिए (Kripya paani dijiye)',
          'सीधे जाइए (Seedhe jaaiye)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Main [Place] se hoon" = I am from [Place].',
      ),
      SpokenDialogueExchange(
        stepIndex: 3,
        avatarPrompt: 'माफ़ कीजिए, रेलवे स्टेशन कहाँ है? (Maaf kijiye, railway station kahaan hai?)',
        avatarPromptMl: 'ക്ഷമിക്കണം, റെയിൽവേ സ്റ്റേഷൻ എവിടെയാണ്?',
        responseOptions: [
          'यहाँ से सीधे जाइए, फिर दाएँ मुड़िए (Yahaan se seedhe jaaiye, phir daayein mudiye)',
          'मेरा भाई छात्र है (Mera bhai chhaatr hai)',
          'मुझे चाय चाहिए (Mujhe chai chahiye)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Seedhe jaaiye" = Go straight, "Daayein mudiye" = Turn right!',
      ),
      SpokenDialogueExchange(
        stepIndex: 4,
        avatarPrompt: 'क्या बस स्टॉप यहाँ से पास है? (Kya bus stop yahaan se paas hai?)',
        avatarPromptMl: 'ബസ് സ്റ്റോപ്പ് ഇവിടെ നിന്ന് അടുത്താണോ?',
        responseOptions: [
          'हाँ, बहुत पास है (Haan, bahut paas hai)',
          'नहीं, मेरा नाम राहुल है (Nahin, mera naam Rahul hai)',
          'तीन कलम (Teen kalam)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Bahut paas hai" = Very near!',
      ),
      SpokenDialogueExchange(
        stepIndex: 5,
        avatarPrompt: 'मदद के लिए बहुत धन्यवाद! (Madad ke liye bahut dhanyavaad!)',
        avatarPromptMl: 'സഹായത്തിന് വളരെ നന്ദി!',
        responseOptions: [
          'कोई बात नहीं, आपका स्वागत है! (Koi baat nahin, aapka swaagat hai!)',
          'कब आएँगे? (Kab aayenge?)',
          'दरवाज़ा बंद है (Darwaaza band hai)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Koi baat nahin" = No problem / You are welcome!',
      ),
    ],
  );

  /// 5️⃣ Day 3 Useful Hindi Phrases (Step 5)
  static const DayUsefulPhrases day3UsefulPhrases = DayUsefulPhrases(
    day: 3,
    anchorTheme: 'Questions & Polite Directions (क्या / कहाँ / कृपया)',
    anchorWord: 'कहाँ',
    emoji: '🧭',
    descriptionEn: 'Master essential question words and polite travel directions in Hindi!',
    descriptionMl: 'ചോദ്യങ്ങൾ ചോദിക്കാനും വഴി മനസ്സിലാക്കാനുമുള്ള പ്രധാന ഹിന്ദി വാക്യങ്ങൾ!',
    phrases: [
      UsefulPhraseItem(
        phraseEn: 'आपका नाम क्या है?',
        meaningMl: 'Aapka naam kya hai? — നിങ്ങളുടെ പേരെന്താണ്?',
        meaningTa: 'Aapka naam kya hai? — உங்கள் பெயர் என்ன?',
        meaningHi: 'आपका नाम क्या है? — What is your name?',
        meaningKn: 'Aapka naam kya hai? — ನಿಮ್ಮ ಹೆಸರೇನು?',
        anchorWord: 'क्या',
        tip: 'Always use "आपका" (Aapka) to be polite!',
      ),
      UsefulPhraseItem(
        phraseEn: 'मेरा नाम किरण है',
        meaningMl: 'Mera naam Kiran hai — എന്റെ പേര് കിരൺ എന്നാണ്',
        meaningTa: 'Mera naam Kiran hai — என் பெயர் கிரண்',
        meaningHi: 'Mera naam Kiran hai — My name is Kiran',
        meaningKn: 'Mera naam Kiran hai — ನನ್ನ ಹೆಸರು ಕಿರಣ್',
        anchorWord: 'नाम',
        tip: '"Mera naam ... hai" = My name is ...',
      ),
      UsefulPhraseItem(
        phraseEn: 'मेडिकल स्टोर कहाँ है?',
        meaningMl: 'Medical store kahaan hai? — മെഡിക്കൽ സ്റ്റോർ എവിടെയാണ്?',
        meaningTa: 'Medical store kahaan hai? — மெடிக்கல் ஸ்டோர் எங்கே உள்ளது?',
        meaningHi: 'Medical store kahaan hai? — Where is the medical store?',
        meaningKn: 'Medical store kahaan hai? — ಮೆಡಿಕಲ್ ಸ್ಟೋರ್ ಎಲ್ಲಿದೆ?',
        anchorWord: 'कहाँ',
        tip: '[Place] + कहाँ है? = Where is [Place]?',
      ),
      UsefulPhraseItem(
        phraseEn: 'कृपया मुझे रास्ता बताइए',
        meaningMl: 'Kripya mujhe raasta bataiye — ദയവായി എനിക്ക് വഴി പറഞ്ഞുതരൂ',
        meaningTa: 'Kripya mujhe raasta bataiye — தயவுசெய்து வழி சொல்லுங்கள்',
        meaningHi: 'Kripya mujhe raasta bataiye — Please tell me the way',
        meaningKn: 'Kripya mujhe raasta bataiye — ದಯವಿಟ್ಟು ದಾರಿ ತಿಳಿಸಿ',
        anchorWord: 'कृपया',
        tip: 'Start polite requests with "कृपया" (Kripya).',
      ),
      UsefulPhraseItem(
        phraseEn: 'सीधे जाइए और बाएँ मुड़िए',
        meaningMl: 'Seedhe jaaiye aur baayein mudiye — നേരെ പോയി ഇടത്തോട്ട് തിരിയുക',
        meaningTa: 'Seedhe jaaiye aur baayein mudiye — நேராக சென்று இடதுபுறம் திரும்புங்கள்',
        meaningHi: 'Seedhe jaaiye aur baayein mudiye — Go straight and turn left',
        meaningKn: 'Seedhe jaaiye aur baayein mudiye — ನೇರವಾಗಿ ಹೋಗಿ ಎಡಕ್ಕೆ ತಿರುಗಿ',
        anchorWord: 'सीधे',
        tip: 'बाएँ (Baayein) = Left, दाएँ (Daayein) = Right.',
      ),
    ],
  );

  /// 6️⃣ Day 3 Reading Passages (Step 6)
  static const List<Map<String, dynamic>> day3ReadingPassages = [
    {
      'part': 1,
      'title': 'नए दोस्त से मुलाकात (Meeting a New Friend) 🤝',
      'bannerEmoji': '🤝 😊 🇮🇳',
      'paragraphEn':
          'नमस्ते! मेरा नाम राहुल है। मैं केरल से हूँ। आपका नाम क्या है? आप कहाँ रहते हैं? आपसे मिलकर बहुत खुशी हुई!\n'
              '(Namaste! Mera naam Rahul hai. Main Kerala se hoon. Aapka naam kya hai? Aap kahaan rehte hain? Aapse milkar bahut khushi hui!)\n'
              'മലയാളം: നമസ്കാരം! എന്റെ പേര് രാഹുൽ എന്നാണ്. ഞാൻ കേരളത്തിൽ നിന്നാണ്. നിങ്ങളുടെ പേരെന്താണ്?',
      'readAloudTarget': 'Namaste! Mera naam Rahul hai. Aapka naam kya hai?',
    },
    {
      'part': 2,
      'title': 'स्टेशन का रास्ता (Way to the Station) 🚆',
      'bannerEmoji': '🚆 🗺️ 🧭',
      'paragraphEn':
          'माफ़ कीजिए, रेलवे स्टेशन यहाँ से कितनी दूर है? कृपया यहाँ से सीधे जाइए, फिर दाएँ मुड़िए। स्टेशन बिल्कुल पास है।\n'
              '(Maaf kijiye, railway station yahaan se kitni door hai? Kripya yahaan se seedhe jaaiye, phir daayein mudiye. Station bilkul paas hai.)\n'
              'മലയാളം: ക്ഷമിക്കണം, റെയിൽവേ സ്റ്റേഷൻ ഇവിടെ നിന്ന് എത്ര ദൂരെയാണ്? ദയവായി നേരെ പോയി വലത്തോട്ട് തിരിയുക.',
      'readAloudTarget': 'Kripya yahaan se seedhe jaaiye, phir daayein mudiye.',
    },
  ];

  /// 7️⃣ Day 3 Verb Timelines (Step 7)
  static const List<VerbTimelineItem> day3VerbTimelines = [
    VerbTimelineItem(
      id: 311,
      baseVerb: 'पूछना',
      meaningMl: 'ചോദിക്കുക (To ask — Poochna)',
      past: 'पूछा',
      present: 'पूछता हूँ',
      future: 'पूछूँगा',
      pastSentence: 'मैंने रास्ता पूछा (Maine raasta poocha)',
      presentSentence: 'मैं नाम पूछता हूँ (Main naam poochta hoon)',
      futureSentence: 'मैं कल पूछूँगा (Main kal poochunga)',
      rhythmChant: 'पूछा → पूछता हूँ → पूछूँगा',
      grammarTrapMl: 'Past: पूछा • Present: पूछता हूँ • Future: पूछूँगा',
    ),
    VerbTimelineItem(
      id: 312,
      baseVerb: 'मुड़ना',
      meaningMl: 'തിരിയുക (To turn — Mudna)',
      past: 'मुड़ा',
      present: 'मुड़ता हूँ',
      future: 'मुड़ूँगा',
      pastSentence: 'वह दाएँ मुड़ा (Woh daayein muda)',
      presentSentence: 'मैं बाएँ मुड़ता हूँ (Main baayein mudta hoon)',
      futureSentence: 'मैं आगे से मुड़ूँगा (Main aage se mudunga)',
      rhythmChant: 'मुड़ा → मुड़ता हूँ → मुड़ूँगा',
      grammarTrapMl: 'Past: मुड़ा • Present: मुड़ता हूँ • Future: मुड़ूँगा',
    ),
    VerbTimelineItem(
      id: 313,
      baseVerb: 'रहना',
      meaningMl: 'താമസിക്കുക (To live / stay — Rehna)',
      past: 'रहा',
      present: 'रहता हूँ',
      future: 'रहूँगा',
      pastSentence: 'मैं दिल्ली में रहा (Main Delhi mein raha)',
      presentSentence: 'मैं कोच्चि में रहता हूँ (Main Kochi mein rehta hoon)',
      futureSentence: 'मैं यहाँ रहूँगा (Main yahaan rahunga)',
      rhythmChant: 'रहा → रहता हूँ → रहूँगा',
      grammarTrapMl: 'Past: रहा • Present: रहता हूँ • Future: रहूँगा',
    ),
  ];

  /// 8️⃣ Day 3 Chat Reply Scenarios (Step 8)
  static const List<ChatReplyScenario> day3ChatReplyScenarios = [
    ChatReplyScenario(
      id: 321,
      avatarPrompt: 'आपका नाम क्या है? (Aapka naam kya hai?)',
      avatarPromptMl: 'നിങ്ങളുടെ പേരെന്താണ്?',
      expectedReply: 'मेरा नाम राहुल है',
      expectedReplyMl: 'Mera naam Rahul hai — എന്റെ പേര് രാഹുൽ എന്നാണ്',
      wordBank: ['मेरा', 'नाम', 'राहुल', 'है'],
      topicTag: 'Intro',
    ),
    ChatReplyScenario(
      id: 322,
      avatarPrompt: 'आप कहाँ से हैं? (Aap kahaan se hain?)',
      avatarPromptMl: 'നിങ്ങൾ എവിടെ നിന്നാണ്?',
      expectedReply: 'मैं केरल से हूँ',
      expectedReplyMl: 'Main Kerala se hoon — ഞാൻ കേരളത്തിൽ നിന്നാണ്',
      wordBank: ['मैं', 'केरल', 'से', 'हूँ'],
      topicTag: 'Place',
    ),
    ChatReplyScenario(
      id: 323,
      avatarPrompt: 'बस स्टॉप किस तरफ़ है? (Bus stop kis taraf hai?)',
      avatarPromptMl: 'ബസ് സ്റ്റോപ്പ് ഏത് ഭാഗത്താണ്?',
      expectedReply: 'आगे सीधे जाइए',
      expectedReplyMl: 'Aage seedhe jaaiye — മുന്നോട്ട് നേരെ പോകൂ',
      wordBank: ['आगे', 'सीधे', 'जाइए'],
      topicTag: 'Directions',
    ),
  ];

  /// 9️⃣ Day 3 Negative Sentence Rounds (Step 9)
  static const List<NegativeSentenceRound> day3NegativeRounds = [
    NegativeSentenceRound(
      id: 421,
      positiveSentence: 'स्टेशन यहाँ से दूर है (Station yahaan se door hai)',
      positiveSentenceMl: 'സ്റ്റേഷൻ ഇവിടെ നിന്ന് ദൂരെയാണ്',
      negativeSentence: 'स्टेशन यहाँ से दूर नहीं है',
      negativeSentenceMl: 'Station yahaan se door nahin hai — സ്റ്റേഷൻ ഇവിടെ നിന്ന് ദൂരെയല്ല',
      ruleTipEn: 'Put "नहीं" before "है" to say "is not far".',
      ruleTipMl: '"नहीं है" ചേർത്ത് "ദൂരെയല്ല" എന്ന് പറയാം.',
      wordBank: ['स्टेशन', 'यहाँ से', 'दूर', 'नहीं है'],
    ),
    NegativeSentenceRound(
      id: 422,
      positiveSentence: 'मुझे रास्ता पता है (Mujhe raasta pata hai)',
      positiveSentenceMl: 'എനിക്ക് വഴി അറിയാം',
      negativeSentence: 'मुझे रास्ता पता नहीं है',
      negativeSentenceMl: 'Mujhe raasta pata nahin hai — എനിക്ക് വഴി അറിയില്ല',
      ruleTipEn: '"पता नहीं है" = do not know.',
      ruleTipMl: '"पता नहीं है" എന്നാൽ "അറിയില്ല".',
      wordBank: ['मुझे', 'रास्ता', 'पता', 'नहीं है'],
    ),
  ];

  /// 🔟 Day 3 Mini Speech Topics (Step 10)
  static const List<MiniSpeechTopic> day3MiniSpeechTopics = [
    MiniSpeechTopic(
      id: 521,
      title: 'मेरा परिचय (My Introduction)',
      emoji: '🙋',
      passageEn: 'नमस्ते! मेरा नाम राहुल है। मैं केरल से हूँ और कोच्चि में रहता हूँ।\n(Namaste! Mera naam Rahul hai. Main Kerala se hoon aur Kochi mein rehta hoon.)',
      passageMl: 'നമസ്കാരം! എന്റെ പേര് രാഹുൽ എന്നാണ്. ഞാൻ കേരളത്തിൽ നിന്നാണ്, കൊച്ചിയിൽ താമസിക്കുന്നു.',
      speechTipEn: 'Speak clearly using "मेरा नाम" and "मैं ... से हूँ".',
      speechTipMl: '"मेरा नाम" ഉം "मैं ... से हूँ" ഉം വ്യക്തമായി പറയൂ.',
    ),
    MiniSpeechTopic(
      id: 522,
      title: 'रास्ता बताना (Giving Directions)',
      emoji: '🧭',
      passageEn: 'कृपया यहाँ से सीधे जाइए, फिर दाएँ मुड़िए। अस्पताल बाएँ तरफ़ है।\n(Kripya yahaan se seedhe jaaiye, phir daayein mudiye. Aspataal baayein taraf hai.)',
      passageMl: 'ദയവായി ഇവിടെ നിന്ന് നേരെ പോയി വലത്തോട്ട് തിരിയുക. ആശുപത്രി ഇടതുവശത്താണ്.',
      speechTipEn: 'Practice सीधे (straight), दाएँ (right), बाएँ (left)!',
      speechTipMl: 'सीधे (നേരെ), दाएँ (വലത്), बाएँ (ഇടത്) എന്നിവ ശീലിക്കൂ!',
    ),
  ];

  /// 1️⃣1️⃣ Day 3 Grammar Timeline Items (Step 11)
  static const List<VerbTimelineItem> day3GrammarTimelines = day3VerbTimelines;

  /// 🔐 Day 3 Secret Code & 10 Fresh Drills
  static const SecretKeyMnemonic day3SecretKey = SecretKeyMnemonic(
    day: 3,
    code: 'क्या / कहाँ / कौन / कब  +  कृपया',
    topic: '5W Question Key & Polite Requests',
    breakdown: 'क्या (What) • कहाँ (Where) • कौन (Who) • कब (When) • कृपया [Request] दीजिए/बताइए',
    exampleEn: 'आपका नाम क्या है? कृपया रास्ता बताइए!  (Aapka naam kya hai? Kripya raasta bataiye!)',
    tipMl: '"क्या, कहाँ, कौन, कब" എന്നീ 4 ചോദ്യവാക്കുകളും "कृपया" ഉം പഠിച്ചാൽ Day 3 ഫുൾ ഈസി!',
    color: Color(0xFFA855F7),
  );

  static const List<({String q, List<String> opts, int ans})> day3SecretDrills = [
    (q: '1. How do you ask "What is your name?" politely in Hindi?', opts: ['आपका नाम क्या है?', 'मेरा नाम क्या है?', 'तुम कौन हो?', 'कब जाओगे?'], ans: 0),
    (q: '2. Which Hindi word means "Where"?', opts: ['कहाँ (Kahaan)', 'कौन (Kaun)', 'कब (Kab)', 'क्या (Kya)'], ans: 0),
    (q: '3. Which word means "Please" in Hindi?', opts: ['कृपया (Kripya)', 'सीधे (Seedhe)', 'यहाँ (Yahaan)', 'वहाँ (Wahaan)'], ans: 0),
    (q: '4. What does "आगे सीधे जाइए" mean?', opts: ['Go straight ahead', 'Turn left', 'Sit here', 'Who is there?'], ans: 0),
    (q: '5. How do you say "Who is at the door?"', opts: ['दरवाज़े पर कौन है?', 'दरवाज़ा कहाँ है?', 'दरवाज़ा कब खुलेगा?', 'दरवाज़ा क्या है?'], ans: 0),
    (q: '6. What does "यहाँ" (Yahaan) mean?', opts: ['Here', 'There', 'Left', 'Right'], ans: 0),
    (q: '7. What does "दाएँ मुड़िए" mean?', opts: ['Turn right', 'Turn left', 'Go straight', 'Stop here'], ans: 0),
    (q: '8. How do you reply to "आपका नाम क्या है?"', opts: ['मेरा नाम [X] है', 'मैं ठीक हूँ', 'यह कलम है', 'हाँ चाहिए'], ans: 0),
    (q: '9. What does "कब" (Kab) mean?', opts: ['When', 'Where', 'What', 'Who'], ans: 0),
    (q: '10. Which Secret Code unlocks Day 3?', opts: ['क्या / कहाँ / कौन / कब + कृपया', 'A.B.C', '1.2.3', 'X.Y.Z'], ans: 0),
  ];

  /// 1️⃣2️⃣ Day 3 Hindi House Attack Questions
  static const List<HouseShieldQuestion> day3HouseAttackQuestions = [
    HouseShieldQuestion(
      id: 'hi3_atk_1',
      question: 'How do you ask "What is your name?" in Hindi?',
      options: ['आपका नाम क्या है?', 'आप कहाँ हैं?', 'आप कौन हैं?', 'आप कब आए?'],
      correctIndex: 0,
      explanation: 'आपका नाम क्या है? = What is your name?',
      category: 'grammar',
      trapType: 'grammar_sentry',
      gameFormat: 'sentence_builder',
    ),
    HouseShieldQuestion(
      id: 'hi3_atk_2',
      question: 'Which word means "Where"?',
      options: ['कहाँ (Kahaan)', 'कब (Kab)', 'कौन (Kaun)', 'क्या (Kya)'],
      correctIndex: 0,
      explanation: 'कहाँ (Kahaan) means Where.',
      category: 'vocab',
      trapType: 'vocab_gate',
      gameFormat: 'chat_reply',
    ),
    HouseShieldQuestion(
      id: 'hi3_atk_3',
      question: 'Translate "Please":',
      options: ['कृपया (Kripya)', 'सीधे (Seedhe)', 'बाएँ (Baayein)', 'पास (Paas)'],
      correctIndex: 0,
      explanation: 'कृपया (Kripya) means Please.',
      category: 'vocab',
      trapType: 'vocab_gate',
      gameFormat: 'chat_reply',
    ),
    HouseShieldQuestion(
      id: 'hi3_atk_4',
      question: 'What does "आगे सीधे जाइए" mean?',
      options: ['Go straight ahead', 'Turn right', 'Turn left', 'Come inside'],
      correctIndex: 0,
      explanation: 'सीधे (Seedhe) = Straight, जाइए (Jaaiye) = Please go.',
      category: 'directions',
      trapType: 'tense_fortress',
      gameFormat: 'verb_timeline',
    ),
  ];
}
