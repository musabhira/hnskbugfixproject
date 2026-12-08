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
import 'hindi_day_ui_bundle.dart';

/// 🇮🇳 Hindi Days 8–10 Curriculum (Zero Duplicates from Days 1–7)
class HindiDays8To10UiData {
  static HindiDayUiBundle? forDay(int day) {
    switch (day) {
      case 8:
        return day8;
      case 9:
        return day9;
      case 10:
        return day10;
      default:
        return null;
    }
  }

  // ===========================================================================
  // DAY 8: HEALTH, DOCTOR & BODY (स्वास्थ्य और डॉक्टर)
  // ===========================================================================
  static const HindiDayUiBundle day8 = HindiDayUiBundle(
    day: 8,
    themeTitle: 'Health & Doctor Spelling',
    grammarTitle: 'Hindi Grammar (दर्द है / तबीयत)',
    patternExamTitle: 'Hindi Pattern Exam (स्वास्थ्य)',
    spellingWords: [
      EssentialWordModel(
        word: 'तबीयत',
        phonetic: 'tabiyat  •  /ta-bi-yat/',
        color: Color(0xFFEF4444),
        meaningMl: 'ആരോഗ്യം (Health)',
        hindiMeaning: 'तबीयत (Health)',
        tamilMeaning: 'உடல்நலம்',
        teluguMeaning: 'ఆరోగ్యం',
        kannadaMeaning: 'ಆರೋಗ್ಯ',
        exampleSentence: 'Meri tabiyat theek nahin hai (I am not feeling well).',
      ),
      EssentialWordModel(
        word: 'बुखार',
        phonetic: 'bukhaar  •  /bu-khaar/',
        color: Color(0xFFF59E0B),
        meaningMl: 'പനി (Fever)',
        hindiMeaning: 'बुखार (Fever)',
        tamilMeaning: 'காய்ச்சல்',
        teluguMeaning: 'జ్వరం',
        kannadaMeaning: 'ಜ್ವರ',
        exampleSentence: 'Mujhe halka bukhaar hai (I have a mild fever).',
      ),
      EssentialWordModel(
        word: 'दवाई',
        phonetic: 'dawaai  •  /da-waa-ee/',
        color: Color(0xFF10B981),
        meaningMl: 'മരുന്ന് (Medicine)',
        hindiMeaning: 'दवाई (Medicine)',
        tamilMeaning: 'மருந்து',
        teluguMeaning: 'మందు',
        kannadaMeaning: 'ಔಷಧಿ',
        exampleSentence: 'Samay par dawaai lijiye (Take medicine on time).',
      ),
      EssentialWordModel(
        word: 'अस्पताल',
        phonetic: 'aspataal  •  /as-pa-taal/',
        color: Color(0xFF38BDF8),
        meaningMl: 'ആശുപത്രി (Hospital)',
        hindiMeaning: 'अस्पताल (Hospital)',
        tamilMeaning: 'மருத்துவமனை',
        teluguMeaning: 'ఆసుపత్రి',
        kannadaMeaning: 'ಆಸ್ಪತ್ರೆ',
        exampleSentence: 'Paas mein ek bada aspataal hai (There is a big hospital nearby).',
      ),
      EssentialWordModel(
        word: 'दर्द',
        phonetic: 'dard  •  /dard/',
        color: Color(0xFFA855F7),
        meaningMl: 'വേദന (Pain)',
        hindiMeaning: 'दर्द (Pain)',
        tamilMeaning: 'வலி',
        teluguMeaning: 'నొప్పి',
        kannadaMeaning: 'ನೋವು',
        exampleSentence: 'Mere sir mein dard hai (I have a headache).',
      ),
      EssentialWordModel(
        word: 'आराम',
        phonetic: 'aaraam  •  /aa-raam/',
        color: Color(0xFF06B6D4),
        meaningMl: 'വിശ്രമം (Rest)',
        hindiMeaning: 'आराम (Rest)',
        tamilMeaning: 'ஓய்வு',
        teluguMeaning: 'విశ్రాంతి',
        kannadaMeaning: 'ವಿಶ್ರಾಂತಿ',
        exampleSentence: 'Aapko aaraam ki zaroorat hai (You need rest).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 801,
        sentence: 'मेरे सिर में दर्द है',
        translationMl: 'Mere sir mein dard hai — എനിക്ക് തലവേദനയുണ്ട്',
        translationHi: 'मेरे सिर में दर्द है — I have a headache',
        translationTa: 'Mere sir mein dard hai — எனக்கு தலைவலி உள்ளது',
        hint: 'Mere sir mein dard hai — I have a headache',
        tiles: [
          SentenceTileData(id: 'hd8_1_1', word: 'मेरे सिर में', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'hd8_1_2', word: 'दर्द', colorType: SentenceTileColor.cyan),
          SentenceTileData(id: 'hd8_1_3', word: 'है', colorType: SentenceTileColor.green),
        ],
      ),
      SentenceChallengeRound(
        id: 802,
        sentence: 'कृपया समय पर दवाई लीजिए',
        translationMl: 'Kripya samay par dawaai lijiye — ദയവായി കൃത്യസമയത്ത് മരുന്ന് കഴിക്കൂ',
        translationHi: 'कृपया समय पर दवाई लीजिए — Please take medicine on time',
        translationTa: 'Kripya samay par dawaai lijiye — தயவுசெய்து சரியான நேரத்தில் மருந்து எடுங்கள்',
        hint: 'Kripya samay par dawaai lijiye — Please take medicine on time',
        tiles: [
          SentenceTileData(id: 'hd8_2_1', word: 'कृपया', colorType: SentenceTileColor.green),
          SentenceTileData(id: 'hd8_2_2', word: 'समय पर', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'hd8_2_3', word: 'दवाई लीजिए', colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {'word': 'सिर', 'meaningEn': 'Sir — Head', 'meaningMl': 'തല (Head)'},
      {'word': 'आँख', 'meaningEn': 'Aankh — Eye', 'meaningMl': 'കണ്ണ് (Eye)'},
      {'word': 'हाथ', 'meaningEn': 'Haath — Hand', 'meaningMl': 'കൈ (Hand)'},
      {'word': 'पैर', 'meaningEn': 'Pair — Leg / Foot', 'meaningMl': 'കാൽ (Leg)'},
      {'word': 'खाँसी', 'meaningEn': 'Khaansi — Cough', 'meaningMl': 'ചുമ (Cough)'},
      {'word': 'जुकाम', 'meaningEn': 'Jukaam — Cold', 'meaningMl': 'ജലദോഷം (Cold)'},
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 8,
      topicTitle: 'Visiting a Doctor in Hindi 🩺',
      topicTitleMl: 'ഡോക്ടറോട് അസുഖം ഹിന്ദിയിൽ പറയാം!',
      scenarioContext: 'Explain symptoms like fever or headache and understand doctor advice.',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt: 'बताइए, आपको क्या परेशानी है? (Bataiye, aapko kya pareshaani hai?)',
          avatarPromptMl: 'പറയൂ, നിങ്ങൾക്ക് എന്താണ് ബുദ്ധിമുട്ട്?',
          responseOptions: [
            'डॉक्टर साहब, मुझे कल से बुखार और सिर दर्द है (Doctor sahab, mujhe kal se bukhaar aur sir dard hai)',
            'यह बहुत सस्ता है (Yeh bahut sasta hai)',
            'मैं स्टेशन जा रहा हूँ (Main station ja raha hoon)',
          ],
          bestResponseIndex: 0,
          speechTip: '"Mujhe [Symptom] hai" = I have [Symptom].',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt: 'तीन दिन यह दवाई लीजिए और आराम कीजिए। (Teen din yeh dawaai lijiye aur aaraam kijiye.)',
          avatarPromptMl: 'മൂന്ന് ദിവസം ഈ മരുന്ന് കഴിച്ച് വിശ്രമിക്കൂ.',
          responseOptions: [
            'जी डॉक्टर, बहुत धन्यवाद! (Ji doctor, bahut dhanyavaad!)',
            'बिल लेकर आइए (Bill lekar aaiye)',
            'सुबह छह बजे (Subah chhah baje)',
          ],
          bestResponseIndex: 0,
          speechTip: '"Ji doctor" = Yes doctor (polite).',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 8,
      anchorTheme: 'Health & Care (तबीयत / दर्द / दवाई)',
      anchorWord: 'तबीयत',
      emoji: '🩺',
      descriptionEn: 'Describe how you feel and talk to a doctor or pharmacist in Hindi!',
      descriptionMl: 'ആരോഗ്യ വിവരങ്ങൾ ഹിന്ദിയിൽ പറയാനുള്ള വാക്യങ്ങൾ!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'मेरी तबीयत ठीक नहीं है',
          meaningMl: 'Meri tabiyat theek nahin hai — എനിക്ക് സുഖമില്ല',
          meaningTa: 'Meri tabiyat theek nahin hai — எனக்கு உடல்நிலை சரியில்லை',
          meaningHi: 'Meri tabiyat theek nahin hai — I am not feeling well',
          meaningKn: 'Meri tabiyat theek nahin hai — ನನ್ನ ಆರೋಗ್ಯ ಸರಿ ಇಲ್ಲ',
          anchorWord: 'तबीयत',
          tip: 'Most important health phrase in Hindi!',
        ),
        UsefulPhraseItem(
          phraseEn: 'जल्दी ठीक हो जाओ!',
          meaningMl: 'Jaldi theek ho jaao! — വേഗം സുഖമാകട്ടെ!',
          meaningTa: 'Jaldi theek ho jaao! — விரைவில் குணமாகுங்கள்!',
          meaningHi: 'Jaldi theek ho jaao! — Get well soon!',
          meaningKn: 'Jaldi theek ho jaao! — ಬೇಗ ಗುಣಮುಖರಾಗಿ!',
          anchorWord: 'ठीक',
          tip: 'Wish someone "Get well soon!"',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'डॉक्टर के पास (At the Clinic) 🏥',
        'bannerEmoji': '🩺 💊 🏥',
        'paragraphEn':
            'कल मेरी तबीयत ठीक नहीं थी। मुझे हल्का बुखार और खाँसी थी। मैं अस्पताल गया। डॉक्टर ने दवाई दी और आराम करने को कहा।\n'
                '(Kal meri tabiyat theek nahin thi. Mujhe halka bukhaar aur khaansi thi. Main aspataal gaya. Doctor ne dawaai di aur aaraam karne ko kaha.)\n'
                'മലയാളം: ഇന്നലെ എനിക്ക് സുഖമില്ലായിരുന്നു. ചെറിയ പനിയും ചുമയും ഉണ്ടായിരുന്നു. ഞാൻ ആശുപത്രിയിൽ പോയി.',
        'readAloudTarget': 'Doctor ne dawaai di aur aaraam karne ko kaha.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 811,
        baseVerb: 'आराम करना',
        meaningMl: 'വിശ്രമിക്കുക (To rest — Aaraam karna)',
        past: 'आराम किया',
        present: 'आराम करता हूँ',
        future: 'आराम करूँगा',
        pastSentence: 'मैंने शाम को आराम किया (Maine shaam ko aaraam kiya)',
        presentSentence: 'मैं घर पर आराम करता हूँ (Main ghar par aaraam karta hoon)',
        futureSentence: 'मैं कल पूरा दिन आराम करूँगा (Main kal poora din aaraam karunga)',
        rhythmChant: 'आराम किया → आराम करता हूँ → आराम करूँगा',
        grammarTrapMl: 'Past: आराम किया • Present: आराम करता हूँ • Future: आराम करूँगा',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 821,
        avatarPrompt: 'आज आपकी तबीयत कैसी है? (Aaj aapki tabiyat kaisi hai?)',
        avatarPromptMl: 'ഇന്ന് നിങ്ങളുടെ ആരോഗ്യം എങ്ങനെയുണ്ട്?',
        expectedReply: 'अब मैं बिल्कुल ठीक हूँ',
        expectedReplyMl: 'Ab main bilkul theek hoon — ഇപ്പോൾ എനിക്ക് പൂർണ്ണ സുഖമാണ്',
        wordBank: ['अब', 'मैं', 'बिल्कुल', 'ठीक हूँ'],
        topicTag: 'Health',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 831,
        positiveSentence: 'मेरी तबीयत ठीक है (Meri tabiyat theek hai)',
        positiveSentenceMl: 'എനിക്ക് സുഖമാണ്',
        negativeSentence: 'मेरी तबीयत ठीक नहीं है',
        negativeSentenceMl: 'Meri tabiyat theek nahin hai — എനിക്ക് സുഖമില്ല',
        ruleTipEn: 'Put "नहीं" before "है".',
        ruleTipMl: '"ठीक नहीं है" = സുഖമില്ല.',
        wordBank: ['मेरी तबीयत', 'ठीक', 'नहीं', 'है'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 841,
        title: 'सेहत का ध्यान (Taking Care of Health)',
        emoji: '💪',
        passageEn: 'अच्छी सेहत के लिए रोज़ पानी पिएँ, अच्छा भोजन करें और पूरा आराम करें।\n(Acchi sehat ke liye roz paani piyein, accha bhojan karein aur poora aaraam karein.)',
        passageMl: 'നല്ല ആരോഗ്യത്തിനായി ദിവസവും വെള്ളം കുടിക്കൂ, നല്ല ഭക്ഷണം കഴിക്കൂ, നന്നായി വിശ്രമിക്കൂ.',
        speechTipEn: 'Speak clearly and confidently!',
        speechTipMl: 'വ്യക്തമായി വായിച്ചു ശീലിക്കൂ!',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 8,
      code: 'मेरे [Body Part] में दर्द है  +  तबीयत',
      topic: 'Health & Symptoms Key',
      breakdown: 'मेरे सिर में दर्द है (Headache) • मुझे बुखार है (I have fever) • दवाई (Medicine)',
      exampleEn: 'मेरी तबीयत ठीक नहीं है, मेरे सिर में दर्द है।  (Meri tabiyat theek nahin hai, mere sir mein dard hai.)',
      tipMl: 'ആശുപത്രിയിലോ ഫാർമസിയിലോ പോകുമ്പോൾ ഈ വാക്യം വളരെ ഉപകാരപ്പെടും!',
      color: Color(0xFFEF4444),
    ),
    secretDrills: [
      (q: '1. What does "बुखार" (Bukhaar) mean?', opts: ['Fever', 'Medicine', 'Hospital', 'Rest'], ans: 0),
      (q: '2. How do you say "I have a headache"?', opts: ['मेरे सिर में दर्द है', 'मुझे मीठा पसंद है', 'ट्रेन कब आएगी', 'दुकान कहाँ है'], ans: 0),
      (q: '3. What does "दवाई" (Dawaai) mean?', opts: ['Medicine', 'Head', 'Pain', 'Doctor'], ans: 0),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'hi8_atk_1',
        question: 'Translate "Hospital":',
        options: ['अस्पताल (Aspataal)', 'दुकान (Dukaan)', 'शहर (Shehar)', 'दफ़्तर (Daftar)'],
        correctIndex: 0,
        explanation: 'अस्पताल (Aspataal) = Hospital.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'chat_reply',
      ),
    ],
  );

  // ===========================================================================
  // DAY 9: WORK, OFFICE & STUDY (काम, दफ़्तर और पढ़ाई)
  // ===========================================================================
  static const HindiDayUiBundle day9 = HindiDayUiBundle(
    day: 9,
    themeTitle: 'Work & Study Spelling',
    grammarTitle: 'Hindi Grammar (करना / चाहिए / मदद)',
    patternExamTitle: 'Hindi Pattern Exam (काम / पढ़ाई)',
    spellingWords: [
      EssentialWordModel(
        word: 'मेहनत',
        phonetic: 'mehnat  •  /meh-nat/',
        color: Color(0xFF10B981),
        meaningMl: 'കഠിനാധ്വാനം (Hard work)',
        hindiMeaning: 'मेहनत (Hard work)',
        tamilMeaning: 'கடின உழைப்பு',
        teluguMeaning: 'కష్టం',
        kannadaMeaning: 'ಕಠಿಣ ಪರಿಶ್ರಮ',
        exampleSentence: 'Mehnat se safalta milti hai (Hard work brings success).',
      ),
      EssentialWordModel(
        word: 'छुट्टी',
        phonetic: 'chhutti  •  /chhut-tee/',
        color: Color(0xFFF59E0B),
        meaningMl: 'അവധി (Holiday / Leave)',
        hindiMeaning: 'छुट्टी (Holiday / Leave)',
        tamilMeaning: 'விடுமுறை',
        teluguMeaning: 'సెలవు',
        kannadaMeaning: 'ರಜೆ',
        exampleSentence: 'Kal meri chhutti hai (Tomorrow is my holiday).',
      ),
      EssentialWordModel(
        word: 'परीक्षा',
        phonetic: 'pareeksha  •  /pa-reek-shaa/',
        color: Color(0xFFA855F7),
        meaningMl: 'പരീക്ഷ (Exam)',
        hindiMeaning: 'परीक्षा (Exam)',
        tamilMeaning: 'தேர்வு',
        teluguMeaning: 'పరీక్ష',
        kannadaMeaning: 'ಪರೀಕ್ಷೆ',
        exampleSentence: 'Agle hafte meri pareeksha hai (My exam is next week).',
      ),
      EssentialWordModel(
        word: 'मदद',
        phonetic: 'madad  •  /ma-dad/',
        color: Color(0xFF38BDF8),
        meaningMl: 'സഹായം (Help)',
        hindiMeaning: 'मदद (Help)',
        tamilMeaning: 'உதவி',
        teluguMeaning: 'సహాయం',
        kannadaMeaning: 'ಸಹಾಯ',
        exampleSentence: 'Kya main aapki madad karoon? (May I help you?)',
      ),
      EssentialWordModel(
        word: 'सफलता',
        phonetic: 'safalta  •  /sa-fal-taa/',
        color: Color(0xFFEC4899),
        meaningMl: 'വിജയം (Success)',
        hindiMeaning: 'सफलता (Success)',
        tamilMeaning: 'வெற்றி',
        teluguMeaning: 'విజయం',
        kannadaMeaning: 'ಯಶಸ್ಸು',
        exampleSentence: 'Aapko safalta milegi (You will achieve success).',
      ),
      EssentialWordModel(
        word: 'सीखना',
        phonetic: 'seekhna  •  /seekh-naa/',
        color: Color(0xFF06B6D4),
        meaningMl: 'പഠിക്കുക (To learn)',
        hindiMeaning: 'सीखना (To learn)',
        tamilMeaning: 'கற்க',
        teluguMeaning: 'నేర్చుకోవడం',
        kannadaMeaning: 'ಕಲಿಯುವುದು',
        exampleSentence: 'Nayi bhasha seekhna accha hai (Learning a new language is good).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 901,
        sentence: 'मेहनत से सफलता मिलती है',
        translationMl: 'Mehnat se safalta milti hai — കഠിനാധ്വാനത്തിലൂടെ വിജയം ലഭിക്കും',
        translationHi: 'मेहनत से सफलता मिलती है — Hard work brings success',
        translationTa: 'Mehnat se safalta milti hai — உழைப்பால் வெற்றி கிடைக்கும்',
        hint: 'Mehnat se safalta milti hai — Hard work brings success',
        tiles: [
          SentenceTileData(id: 'hd9_1_1', word: 'मेहनत से', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'hd9_1_2', word: 'सफलता', colorType: SentenceTileColor.cyan),
          SentenceTileData(id: 'hd9_1_3', word: 'मिलती है', colorType: SentenceTileColor.green),
        ],
      ),
      SentenceChallengeRound(
        id: 902,
        sentence: 'क्या आप मेरी मदद करेंगे',
        translationMl: 'Kya aap meri madad karenge? — നിങ്ങൾ എന്നെ സഹായിക്കുമോ?',
        translationHi: 'क्या आप मेरी मदद करेंगे — Will you help me?',
        translationTa: 'Kya aap meri madad karenge — நீங்கள் எனக்கு உதவுவீர்களா?',
        hint: 'Kya aap meri madad karenge — Will you help me?',
        tiles: [
          SentenceTileData(id: 'hd9_2_1', word: 'क्या आप', colorType: SentenceTileColor.green),
          SentenceTileData(id: 'hd9_2_2', word: 'मेरी मदद', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'hd9_2_3', word: 'करेंगे', colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {'word': 'कॉलेज', 'meaningEn': 'College — College', 'meaningMl': 'കോളേജ് (College)'},
      {'word': 'बैठक', 'meaningEn': 'Baithak — Meeting', 'meaningMl': 'മീറ്റിംഗ് (Meeting)'},
      {'word': 'नौकरी', 'meaningEn': 'Naukri — Job', 'meaningMl': 'ജോലി (Job)'},
      {'word': 'सवाल', 'meaningEn': 'Sawaal — Question', 'meaningMl': 'ചോദ്യം (Question)'},
      {'word': 'जवाब', 'meaningEn': 'Jawaab — Answer', 'meaningMl': 'ഉത്തരം (Answer)'},
      {'word': 'कागज़', 'meaningEn': 'Kaagaz — Paper', 'meaningMl': 'പേപ്പർ (Paper)'},
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 9,
      topicTitle: 'Office, Study & Teamwork 💼',
      topicTitleMl: 'ഓഫീസിലും പഠനത്തിലും ഹിന്ദിയിൽ സംസാരിക്കാം!',
      scenarioContext: 'Talk about work, exams, holidays, and offering help.',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt: 'आपकी परीक्षा कब है? (Aapki pareeksha kab hai?)',
          avatarPromptMl: 'നിങ്ങളുടെ പരീക്ഷ എപ്പോഴാണ്?',
          responseOptions: [
            'मेरी परीक्षा अगले सप्ताह है, मैं मेहनत कर रहा हूँ (Meri pareeksha agle saptah hai, main mehnat kar raha hoon)',
            'मुझे बुखार है (Mujhe bukhaar hai)',
            'दो टिकट दीजिए (Do ticket dijiye)',
          ],
          bestResponseIndex: 0,
          speechTip: '"Agle saptah" = Next week!',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt: 'क्या मैं आपकी मदद करूँ? (Kya main aapki madad karoon?)',
          avatarPromptMl: 'ഞാൻ നിങ്ങളെ സഹായിക്കട്ടെ?',
          responseOptions: [
            'जी हाँ, बहुत-बहुत धन्यवाद! (Ji haan, bahut-bahut dhanyavaad!)',
            'चाय ठंडी है (Chai thandi hai)',
            'रात को दस बजे (Raat ko das baje)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Accept help warmly with "Ji haan, dhanyavaad!"',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 9,
      anchorTheme: 'Work & Study (मेहनत / मदद / छुट्टी)',
      anchorWord: 'मदद',
      emoji: '💼',
      descriptionEn: 'Speak confidently with colleagues, classmates, and teachers in Hindi!',
      descriptionMl: 'ജോലിസ്ഥലത്തും പഠനത്തിലും ഉപയോഗിക്കാനുള്ള ഹിന്ദി വാക്യങ്ങൾ!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'क्या मैं आपकी मदद कर सकता हूँ?',
          meaningMl: 'Kya main aapki madad kar sakta hoon? — എനിക്ക് നിങ്ങളെ സഹായിക്കാൻ കഴിയുമോ?',
          meaningTa: 'Kya main aapki madad kar sakta hoon? — நான் உங்களுக்கு உதவலாமா?',
          meaningHi: 'Kya main aapki madad kar sakta hoon? — Can I help you?',
          meaningKn: 'Kya main aapki madad kar sakta hoon? — ನಾನು ನಿಮಗೆ ಸಹಾಯ ಮಾಡಬಹುದೇ?',
          anchorWord: 'मदद',
          tip: 'Polite offer to help!',
        ),
        UsefulPhraseItem(
          phraseEn: 'मेरा एक सवाल है',
          meaningMl: 'Mera ek sawaal hai — എനിക്കൊരു ചോദ്യമുണ്ട്',
          meaningTa: 'Mera ek sawaal hai — எனக்கு ஒரு கேள்வி உள்ளது',
          meaningHi: 'Mera ek sawaal hai — I have a question',
          meaningKn: 'Mera ek sawaal hai — ನನಗೊಂದು ಪ್ರಶ್ನೆ ಇದೆ',
          anchorWord: 'सवाल',
          tip: 'सवाल (sawaal) = question, जवाब (jawaab) = answer.',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'मेहनत का फल (Fruit of Hard Work) 🏆',
        'bannerEmoji': '💼 📚 🏆',
        'paragraphEn':
            'राहुल रोज़ कॉलेज जाता है और मन लगाकर पढ़ाई करता है। परीक्षा से पहले उसने बहुत मेहनत की और उसे शानदार सफलता मिली!\n'
                '(Rahul roz college jaata hai aur man lagaakar padhai karta hai. Pareeksha se pehle usne bahut mehnat ki aur use shaandaar safalta mili!)\n'
                'മലയാളം: രാഹുൽ ദിവസവും കോളേജിൽ പോയി നന്നായി പഠിക്കുന്നു. കഠിനാധ്വാനത്തിലൂടെ അവന് വലിയ വിജയം ലഭിച്ചു!',
        'readAloudTarget': 'Usne bahut mehnat ki aur use shaandaar safalta mili.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 911,
        baseVerb: 'मदद करना',
        meaningMl: 'സഹായിക്കുക (To help — Madad karna)',
        past: 'मदद की',
        present: 'मदद करता हूँ',
        future: 'मदद करूँगा',
        pastSentence: 'मैंने दोस्त की मदद की (Maine dost ki madad ki)',
        presentSentence: 'मैं सबकी मदद करता हूँ (Main sabki madad karta hoon)',
        futureSentence: 'मैं आपकी मदद करूँगा (Main aapki madad karunga)',
        rhythmChant: 'मदद की → मदद करता हूँ → मदद करूँगा',
        grammarTrapMl: 'Past: मदद की • Present: मदद करता हूँ • Future: मदद करूँगा',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 921,
        avatarPrompt: 'कल क्या है? (Kal kya hai?)',
        avatarPromptMl: 'നാളെ എന്താണ്?',
        expectedReply: 'कल मेरी छुट्टी है',
        expectedReplyMl: 'Kal meri chhutti hai — നാളെ എനിക്ക് അവധിയാണ്',
        wordBank: ['कल', 'मेरी', 'छुट्टी', 'है'],
        topicTag: 'Work',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 931,
        positiveSentence: 'आज मेरी छुट्टी है (Aaj meri chhutti hai)',
        positiveSentenceMl: 'ഇന്ന് എനിക്ക് അവധിയാണ്',
        negativeSentence: 'आज मेरी छुट्टी नहीं है',
        negativeSentenceMl: 'Aaj meri chhutti nahin hai — ഇന്ന് എനിക്ക് അവധിയില്ല',
        ruleTipEn: 'Put "नहीं" before "है".',
        ruleTipMl: '"नहीं है" ചേർക്കൂ.',
        wordBank: ['आज', 'मेरी छुट्टी', 'नहीं', 'है'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 941,
        title: 'मेरा लक्ष्य (My Goal)',
        emoji: '🎯',
        passageEn: 'मैं रोज़ कुछ नया सीखता हूँ। मुझे विश्वास है कि मेहनत से हर सफलता मिलती है!\n(Main roz kuch naya seekhta hoon. Mujhe vishwaas hai ki mehnat se har safalta milti hai!)',
        passageMl: 'ഞാൻ ദിവസവും പുതിയ കാര്യങ്ങൾ പഠിക്കുന്നു. കഠിനാധ്വാനത്തിലൂടെ എല്ലാ വിജയവും നേടാമെന്ന് എനിക്ക് ഉറപ്പുണ്ട്!',
        speechTipEn: 'Speak with confidence!',
        speechTipMl: 'ആത്മവിശ്വാസത്തോടെ പറയൂ!',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 9,
      code: 'सकता हूँ (Can)  +  मेहनत / मदद',
      topic: 'Ability & Polite Help Key',
      breakdown: 'मैं [Verb] सकता/सकती हूँ (I can...) • क्या मैं मदद करूँ? (May I help?)',
      exampleEn: 'मैं हिंदी बोल सकता हूँ! क्या मैं आपकी मदद कर सकता हूँ?',
      tipMl: '"സക്താ ഹൂം / സക്തീ ഹൂം" ചേർത്താൽ "എനിക്ക് ചെയ്യാൻ കഴിയും (I can)" എന്ന് പറയാം!',
      color: Color(0xFFA855F7),
    ),
    secretDrills: [
      (q: '1. What does "छुट्टी" (Chhutti) mean?', opts: ['Holiday / Leave', 'Exam', 'Help', 'Paper'], ans: 0),
      (q: '2. What does "मदद" (Madad) mean?', opts: ['Help', 'Success', 'Job', 'Meeting'], ans: 0),
      (q: '3. How do you say "I can speak Hindi"?', opts: ['मैं हिंदी बोल सकता हूँ', 'मैं हिंदी नहीं', 'कहाँ हिंदी है', 'कितने रुपये'], ans: 0),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'hi9_atk_1',
        question: 'Translate "Success":',
        options: ['सफलता (Safalta)', 'छुट्टी (Chhutti)', 'सवाल (Sawaal)', 'कागज़ (Kaagaz)'],
        correctIndex: 0,
        explanation: 'सफलता (Safalta) = Success.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'chat_reply',
      ),
    ],
  );

  // ===========================================================================
  // DAY 10: EMOTIONS, WEATHER & FUTURE PLANS (मौसम, भावनाएँ और भविष्य)
  // ===========================================================================
  static const HindiDayUiBundle day10 = HindiDayUiBundle(
    day: 10,
    themeTitle: 'Weather & Future Spelling',
    grammarTitle: 'Hindi Grammar (गा / गी / गे — Future)',
    patternExamTitle: 'Hindi Pattern Exam (मौसम / भविष्य)',
    spellingWords: [
      EssentialWordModel(
        word: 'मौसम',
        phonetic: 'mausam  •  /mau-sam/',
        color: Color(0xFF38BDF8),
        meaningMl: 'കാലാവസ്ഥ (Weather)',
        hindiMeaning: 'मौसम (Weather)',
        tamilMeaning: 'வானிலை',
        teluguMeaning: 'వాతావరణం',
        kannadaMeaning: 'ಹವಾಮಾನ',
        exampleSentence: 'Aaj mausam bahut suhaana hai (The weather is very pleasant today).',
      ),
      EssentialWordModel(
        word: 'बारिश',
        phonetic: 'baarish  •  /baa-rish/',
        color: Color(0xFF06B6D4),
        meaningMl: 'മഴ (Rain)',
        hindiMeaning: 'बारिश (Rain)',
        tamilMeaning: 'மழை',
        teluguMeaning: 'వర్షం',
        kannadaMeaning: 'ಮಳೆ',
        exampleSentence: 'Baahar baarish ho rahi hai (It is raining outside).',
      ),
      EssentialWordModel(
        word: 'धूप',
        phonetic: 'dhoop  •  /dhoop/',
        color: Color(0xFFF59E0B),
        meaningMl: 'വെയിൽ (Sunlight)',
        hindiMeaning: 'धूप (Sunlight)',
        tamilMeaning: 'வெயில்',
        teluguMeaning: 'ఎండ',
        kannadaMeaning: 'ಬಿಸಿಲು',
        exampleSentence: 'Aaj tez dhoop hai (Today there is bright sunlight).',
      ),
      EssentialWordModel(
        word: 'खुश',
        phonetic: 'khush  •  /khush/',
        color: Color(0xFF10B981),
        meaningMl: 'സന്തോഷമുള്ള (Happy)',
        hindiMeaning: 'खुश (Happy)',
        tamilMeaning: 'மகிழ்ச்சி',
        teluguMeaning: 'సంతోషం',
        kannadaMeaning: 'ಸಂತೋಷ',
        exampleSentence: 'Main aaj bahut khush hoon (I am very happy today).',
      ),
      EssentialWordModel(
        word: 'ज़्यादा',
        phonetic: 'zyaada  •  /zyaa-daa/',
        color: Color(0xFFA855F7),
        meaningMl: 'കൂടുതൽ (More / Much)',
        hindiMeaning: 'ज़्यादा (More)',
        tamilMeaning: 'அதிகம்',
        teluguMeaning: 'ఎక్కువ',
        kannadaMeaning: 'ಹೆಚ್ಚು',
        exampleSentence: 'Aaj zyaada garmi nahin hai (It is not too hot today).',
      ),
      EssentialWordModel(
        word: 'ज़रूर',
        phonetic: 'zaroor  •  /za-roor/',
        color: Color(0xFFEC4899),
        meaningMl: 'തീർച്ചയായും (Definitely)',
        hindiMeaning: 'ज़रूर (Definitely)',
        tamilMeaning: 'நிச்சயமாக',
        teluguMeaning: 'ఖచ్చితంగా',
        kannadaMeaning: 'ಖಂಡಿತ',
        exampleSentence: 'Main kal zaroor aaoonga (I will definitely come tomorrow).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 1001,
        sentence: 'आज मौसम बहुत अच्छा है',
        translationMl: 'Aaj mausam bahut accha hai — ഇന്ന് കാലാവസ്ഥ വളരെ നല്ലതാണ്',
        translationHi: 'आज मौसम बहुत अच्छा है — The weather is very nice today',
        translationTa: 'Aaj mausam bahut accha hai — இன்று வானிலை மிகவும் நன்றாக உள்ளது',
        hint: 'Aaj mausam bahut accha hai — The weather is very nice today',
        tiles: [
          SentenceTileData(id: 'hd10_1_1', word: 'आज मौसम', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'hd10_1_2', word: 'बहुत अच्छा', colorType: SentenceTileColor.cyan),
          SentenceTileData(id: 'hd10_1_3', word: 'है', colorType: SentenceTileColor.green),
        ],
      ),
      SentenceChallengeRound(
        id: 1002,
        sentence: 'मैं कल ज़रूर आऊँगा',
        translationMl: 'Main kal zaroor aaoonga — ഞാൻ നാളെ തീർച്ചയായും വരും',
        translationHi: 'मैं कल ज़रूर आऊँगा — I will definitely come tomorrow',
        translationTa: 'Main kal zaroor aaoonga — நான் நாளை நிச்சயமாக வருவேன்',
        hint: 'Main kal zaroor aaoonga — I will definitely come tomorrow',
        tiles: [
          SentenceTileData(id: 'hd10_2_1', word: 'मैं कल', colorType: SentenceTileColor.green),
          SentenceTileData(id: 'hd10_2_2', word: 'ज़रूर', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'hd10_2_3', word: 'आऊँगा', colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {'word': 'हवा', 'meaningEn': 'Hawa — Wind / Air', 'meaningMl': 'കാറ്റ് (Wind)'},
      {'word': 'बादल', 'meaningEn': 'Baadal — Cloud', 'meaningMl': 'മേഘം (Cloud)'},
      {'word': 'सपना', 'meaningEn': 'Sapna — Dream', 'meaningMl': 'സ്വപ്നം (Dream)'},
      {'word': 'वादा', 'meaningEn': 'Waada — Promise', 'meaningMl': 'വാഗ്ദാനം (Promise)'},
      {'word': 'भविष्य', 'meaningEn': 'Bhavishya — Future', 'meaningMl': 'ഭാവി (Future)'},
      {'word': 'उम्मीद', 'meaningEn': 'Ummeed — Hope', 'meaningMl': 'പ്രതീക്ഷ (Hope)'},
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 10,
      topicTitle: 'Weather, Feelings & Future Plans 🌤️',
      topicTitleMl: 'കാലാവസ്ഥയും ഭാവി പദ്ധതികളും ഹിന്ദിയിൽ സംസാരിക്കാം!',
      scenarioContext: 'Talk about rain/sunlight, express happiness, and make future plans.',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt: 'आज आपके शहर में मौसम कैसा है? (Aaj aapke shehar mein mausam kaisa hai?)',
          avatarPromptMl: 'ഇന്ന് നിങ്ങളുടെ നഗരത്തിൽ കാലാവസ്ഥ എങ്ങനെയാണ്?',
          responseOptions: [
            'आज मौसम बहुत अच्छा है और ठंडी हवा चल रही है (Aaj mausam bahut accha hai aur thandi hawa chal rahi hai)',
            'मेरे पास दो कलम हैं (Mere paas do kalam hain)',
            'कीमत सौ रुपये है (Keemat sau rupaye hai)',
          ],
          bestResponseIndex: 0,
          speechTip: '"Mausam bahut accha hai" = The weather is great!',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt: 'कल आप क्या करेंगे? (Kal aap kya karenge?)',
          avatarPromptMl: 'നാളെ നിങ്ങൾ എന്താണ് ചെയ്യുക?',
          responseOptions: [
            'कल मैं अपने दोस्तों से ज़रूर मिलूँगा (Kal main apne doston se zaroor milunga)',
            'मुझे बुखार था (Mujhe bukhaar tha)',
            'नमक कम है (Namak kam hai)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Future tense ends with "-ऊँगा / -ऊँगी"!',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 10,
      anchorTheme: 'Weather & Future (मौसम / बारिश / ज़रूर)',
      anchorWord: 'मौसम',
      emoji: '🌤️',
      descriptionEn: 'Talk about weather, feelings, and your bright future plans in Hindi!',
      descriptionMl: 'കാലാവസ്ഥയും ഭാവി കാര്യങ്ങളും പറയാനുള്ള ഹിന്ദി വാക്യങ്ങൾ!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'आज बहुत अच्छी बारिश हो रही है',
          meaningMl: 'Aaj bahut acchi baarish ho rahi hai — ഇന്ന് നല്ല മഴ പെയ്യുന്നുണ്ട്',
          meaningTa: 'Aaj bahut acchi baarish ho rahi hai — இன்று நல்ல மழை பெய்கிறது',
          meaningHi: 'Aaj bahut acchi baarish ho rahi hai — It is raining nicely today',
          meaningKn: 'Aaj bahut acchi baarish ho rahi hai — ಇಂದು ಚೆನ್ನಾಗಿ ಮಳೆಯಾಗುತ್ತಿದೆ',
          anchorWord: 'बारिश',
          tip: 'बारिश हो रही है = It is raining!',
        ),
        UsefulPhraseItem(
          phraseEn: 'हम फिर ज़रूर मिलेंगे!',
          meaningMl: 'Hum phir zaroor milenge! — നമ്മൾ വീണ്ടും തീർച്ചയായും കാണാം!',
          meaningTa: 'Hum phir zaroor milenge! — நாம் மீண்டும் நிச்சயம் சந்திப்போம்!',
          meaningHi: 'Hum phir zaroor milenge! — We will definitely meet again!',
          meaningKn: 'Hum phir zaroor milenge! — ನಾವು ಮತ್ತೆ ಖಂಡಿತ ಸಿಗೋಣ!',
          anchorWord: 'ज़रूर',
          tip: 'Great way to say goodbye with warmth!',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'बारिश का सुहाना दिन (A Pleasant Rainy Day) 🌧️',
        'bannerEmoji': '🌧️ ☁️ 😊',
        'paragraphEn':
            'आसमान में काले बादल हैं और बाहर बारिश हो रही है। ठंडी हवा से मौसम बहुत अच्छा हो गया है। आज मैं बहुत खुश हूँ!\n'
                '(Aasmaan mein kaale baadal hain aur baahar baarish ho rahi hai. Thandi hawa se mausam bahut accha ho gaya hai. Aaj main bahut khush hoon!)\n'
                'മലയാളം: ആകാശത്ത് കറുത്ത മേഘങ്ങളുണ്ട്, പുറത്ത് മഴ പെയ്യുന്നു. ഇന്ന് ഞാൻ വളരെ സന്തോഷവാനാണ്!',
        'readAloudTarget': 'Thandi hawa se mausam bahut accha ho gaya hai. Aaj main bahut khush hoon.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 1011,
        baseVerb: 'मिलना',
        meaningMl: 'കാണുക / കണ്ടുമുട്ടുക (To meet — Milna)',
        past: 'मिला',
        present: 'मिलता हूँ',
        future: 'मिलूँगा',
        pastSentence: 'मैं दोस्त से मिला (Main dost se mila)',
        presentSentence: 'मैं शाम को मिलता हूँ (Main shaam ko milta hoon)',
        futureSentence: 'हम कल ज़रूर मिलेंगे (Hum kal zaroor milenge)',
        rhythmChant: 'मिला → मिलता हूँ → मिलूँगा',
        grammarTrapMl: 'Past: मिला • Present: मिलता हूँ • Future: मिलूँगा',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 1021,
        avatarPrompt: 'आज आप कैसा महसूस कर रहे हैं? (Aaj aap kaisa mehsoos kar rahe hain?)',
        avatarPromptMl: 'ഇന്ന് നിങ്ങൾക്ക് എങ്ങനെ തോന്നുന്നു?',
        expectedReply: 'मैं आज बहुत खुश हूँ',
        expectedReplyMl: 'Main aaj bahut khush hoon — ഇന്ന് ഞാൻ വളരെ സന്തോഷവാനാണ്',
        wordBank: ['मैं', 'आज', 'बहुत खुश', 'हूँ'],
        topicTag: 'Feelings',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 1031,
        positiveSentence: 'आज तेज़ धूप है (Aaj tez dhoop hai)',
        positiveSentenceMl: 'ഇന്ന് നല്ല വെയിലുണ്ട്',
        negativeSentence: 'आज तेज़ धूप नहीं है',
        negativeSentenceMl: 'Aaj tez dhoop nahin hai — ഇന്ന് കടുത്ത വെയിലില്ല',
        ruleTipEn: 'Put "नहीं" before "है".',
        ruleTipMl: '"नहीं है" ചേർക്കൂ.',
        wordBank: ['आज', 'तेज़ धूप', 'नहीं', 'है'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 1041,
        title: '10 दिन की हिंदी सफलता (10-Day Hindi Success)',
        emoji: '🏆',
        passageEn: 'दस दिनों में मैंने बहुत हिंदी सीखी है। अब मैं आत्मविश्वास से हिंदी बोलूँगा और आगे भी रोज़ अभ्यास करूँगा!\n(Das dinon mein maine bahut Hindi seekhi hai. Ab main aatmavishwas se Hindi bolunga aur aage bhi roz abhyaas karunga!)',
        passageMl: '10 ദിവസം കൊണ്ട് ഞാൻ ധാരാളം ഹിന്ദി പഠിച്ചു. ഇനി ആത്മവിശ്വാസത്തോടെ ഹിന്ദി സംസാരിക്കും!',
        speechTipEn: 'Celebrate your 10-day Hindi milestone!',
        speechTipMl: '10 ദിവസത്തെ ഹിന്ദി നേട്ടം ആഘോഷിക്കൂ!',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 10,
      code: 'मैं [Verb]ऊँगा / ऊँगी  +  ज़रूर',
      topic: 'Future Tense & Promise Key',
      breakdown: 'मैं जाऊँगा/जाऊँगी (I will go) • हम मिलेंगे (We will meet) • ज़रूर (Definitely)',
      exampleEn: 'हम कल ज़रूर मिलेंगे!  (Hum kal zaroor milenge!)',
      tipMl: 'ഭാവി കാര്യങ്ങൾ പറയാൻ "-ऊँगा / -ऊँगी" (Male/Female) അല്ലെങ്കിൽ "-एंगे" (We) ഉപയോഗിക്കൂ!',
      color: Color(0xFFEC4899),
    ),
    secretDrills: [
      (q: '1. What does "मौसम" (Mausam) mean?', opts: ['Weather', 'Rain', 'Wind', 'Promise'], ans: 0),
      (q: '2. What does "बारिश" (Baarish) mean?', opts: ['Rain', 'Sunlight', 'Cloud', 'Happy'], ans: 0),
      (q: '3. How do you say "We will definitely meet"?', opts: ['हम ज़रूर मिलेंगे', 'हम कहाँ हैं', 'आज धूप है', 'कीमत क्या है'], ans: 0),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'hi10_atk_1',
        question: 'Translate "Happy":',
        options: ['खुश (Khush)', 'धूप (Dhoop)', 'हवा (Hawa)', 'सपना (Sapna)'],
        correctIndex: 0,
        explanation: 'खुश (Khush) = Happy.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'hi10_atk_2',
        question: 'What does "ज़रूर" (Zaroor) mean?',
        options: ['Definitely', 'Never', 'Slowly', 'Yesterday'],
        correctIndex: 0,
        explanation: 'ज़रूर (Zaroor) = Definitely.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'chat_reply',
      ),
    ],
  );
}
