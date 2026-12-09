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
import 'german_day_ui_bundle.dart';

/// 🇩🇪 German Day 2 Curriculum Adapter (14-Step Day 1 UI Format — No Alphabet Repeat)
/// Focus: German Numbers (1–10), Pronouns (ich, du, wir), Verbs sein/haben & Everyday Objects.
class GermanDay2EnglishUiData {
  static const GermanDayUiBundle bundle = GermanDayUiBundle(
    day: 2,
    step1Title: 'German Numbers 1–10 Spelling',
    step3Title: 'Everyday Objects Drive',
    step11Title: 'Deutsch Grammatik (sein / haben)',
    step13Title: 'Satzmuster (Mein / Dein)',
    spellingWords: [
      EssentialWordModel(
        word: 'eins',
        phonetic: 'ains  •  /aɪns/',
        color: Color(0xFF10B981),
        meaningMl: 'ഒന്ന് (1 — One)',
        hindiMeaning: 'एक (1)',
        tamilMeaning: 'ஒன்று (1)',
        teluguMeaning: 'ఒకటి (1)',
        kannadaMeaning: 'ಒಂದು (1)',
        exampleSentence: 'Ich habe ein Buch (I have one book).',
      ),
      EssentialWordModel(
        word: 'zwei',
        phonetic: 'tsvai  •  /tsvaɪ/',
        color: Color(0xFF38BDF8),
        meaningMl: 'രണ്ട് (2 — Two)',
        hindiMeaning: 'दो (2)',
        tamilMeaning: 'இரண்டு (2)',
        teluguMeaning: 'రెండు (2)',
        kannadaMeaning: 'ಎರಡು (2)',
        exampleSentence: 'Zwei Kaffee, bitte (Two coffees, please).',
      ),
      EssentialWordModel(
        word: 'drei',
        phonetic: 'drai  •  /draɪ/',
        color: Color(0xFFA855F7),
        meaningMl: 'മൂന്ന് (3 — Three)',
        hindiMeaning: 'तीन (3)',
        tamilMeaning: 'மூன்று (3)',
        teluguMeaning: 'మూడు (3)',
        kannadaMeaning: 'ಮೂರು (3)',
        exampleSentence: 'Drei Tage (Three days).',
      ),
      EssentialWordModel(
        word: 'vier',
        phonetic: 'feer  •  /fiːɐ̯/',
        color: Color(0xFFF59E0B),
        meaningMl: 'നാല് (4 — Four)',
        hindiMeaning: 'चार (4)',
        tamilMeaning: 'நான்கு (4)',
        teluguMeaning: 'నాలుగు (4)',
        kannadaMeaning: 'ನಾಲ್ಕು (4)',
        exampleSentence: 'Um vier Uhr (At four o\'clock).',
      ),
      EssentialWordModel(
        word: 'fünf',
        phonetic: 'fünf  •  /fʏnf/',
        color: Color(0xFFEF4444),
        meaningMl: 'അഞ്ച് (5 — Five)',
        hindiMeaning: 'पाँच (5)',
        tamilMeaning: 'ஐந்து (5)',
        teluguMeaning: 'ఐదు (5)',
        kannadaMeaning: 'ಐದು (5)',
        exampleSentence: 'Fünf Minuten, bitte (Five minutes, please).',
      ),
      EssentialWordModel(
        word: 'zehn',
        phonetic: 'tsehn  •  /tseːn/',
        color: Color(0xFF06B6D4),
        meaningMl: 'പത്ത് (10 — Ten)',
        hindiMeaning: 'दस (10)',
        tamilMeaning: 'பத்து (10)',
        teluguMeaning: 'పది (10)',
        kannadaMeaning: 'ಹತ್ತು (10)',
        exampleSentence: 'Ich zähle bis zehn (I count to ten).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 2201,
        sentence: 'Ich habe ein Buch',
        translationMl: 'എനിക്ക് ഒരു പുസ്തകമുണ്ട് (I have a book)',
        translationHi: 'मेरे पास एक किताब है (I have a book)',
        translationTa: 'என்னிடம் ஒரு புத்தகம் உள்ளது',
        hint: 'Ich habe ein Buch — I have a book',
        tiles: [
          SentenceTileData(id: 'de2_1_1', word: 'Ich', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'de2_1_2', word: 'habe', colorType: SentenceTileColor.cyan),
          SentenceTileData(id: 'de2_1_3', word: 'ein Buch', colorType: SentenceTileColor.green),
        ],
      ),
      SentenceChallengeRound(
        id: 2202,
        sentence: 'Wie geht es dir',
        translationMl: 'നിങ്ങൾക്ക് സുഖമാണോ? (How are you?)',
        translationHi: 'आप कैसे हैं? (How are you?)',
        translationTa: 'நீங்கள் எப்படி இருக்கிறீர்கள்?',
        hint: 'Wie geht es dir — How are you?',
        tiles: [
          SentenceTileData(id: 'de2_2_1', word: 'Wie', colorType: SentenceTileColor.green),
          SentenceTileData(id: 'de2_2_2', word: 'geht es', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'de2_2_3', word: 'dir', colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 2203,
        sentence: 'Mein Name ist Lukas',
        translationMl: 'എന്റെ പേര് ലൂക്കാസ് എന്നാണ് (My name is Lukas)',
        translationHi: 'मेरा नाम लुकास है (My name is Lukas)',
        translationTa: 'என் பெயர் லூக்காஸ்',
        hint: 'Mein Name ist Lukas — My name is Lukas',
        tiles: [
          SentenceTileData(id: 'de2_3_1', word: 'Mein Name', colorType: SentenceTileColor.cyan),
          SentenceTileData(id: 'de2_3_2', word: 'ist', colorType: SentenceTileColor.magenta),
          SentenceTileData(id: 'de2_3_3', word: 'Lukas', colorType: SentenceTileColor.green),
        ],
      ),
    ],
    vocabCheckpoints: [
      {'word': 'das Buch', 'meaningEn': 'Das Buch — The book', 'meaningMl': 'പുസ്തകം (Book)'},
      {'word': 'der Tisch', 'meaningEn': 'Der Tisch — The table', 'meaningMl': 'മേശ (Table)'},
      {'word': 'das Wasser', 'meaningEn': 'Das Wasser — The water', 'meaningMl': 'വെള്ളം (Water)'},
      {'word': 'der Kaffee', 'meaningEn': 'Der Kaffee — The coffee', 'meaningMl': 'കാപ്പി (Coffee)'},
      {'word': 'das Haus', 'meaningEn': 'Das Haus — The house', 'meaningMl': 'വീട് (House)'},
      {'word': 'der Freund', 'meaningEn': 'Der Freund — The friend', 'meaningMl': 'സുഹൃത്ത് (Friend)'},
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 2,
      topicTitle: 'Spoken German — Numbers, Pronouns & Polite Phrases 🇩🇪',
      topicTitleMl: 'ജർമ്മൻ അക്കങ്ങളും നിത്യോപയോഗ വാചകങ്ങളും സംസാരിച്ചു പഠിക്കാം!',
      scenarioContext: 'Greet someone, count items, and say what you have in German.',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt: 'Hallo! Wie geht es dir heute?',
          avatarPromptMl: 'ഹലോ! ഇന്ന് നിങ്ങൾക്ക് സുഖമാണോ?',
          responseOptions: [
            'Mir geht es gut, danke!',
            'Zwei Bücher',
            'Das Haus',
          ],
          bestResponseIndex: 0,
          speechTip: '"Mir geht es gut, danke!" = I am doing well, thanks!',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt: 'Was möchtest du trinken? (What would you like to drink?)',
          avatarPromptMl: 'നിങ്ങൾക്ക് എന്താണ് കുടിക്കാൻ വേണ്ടത്?',
          responseOptions: [
            'Ein Wasser und zwei Kaffee, bitte!',
            'Ich heiße Anna',
            'Drei Tage',
          ],
          bestResponseIndex: 0,
          speechTip: 'Always add "bitte" (please) at the end!',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 2,
      anchorTheme: 'Polite Basics & Possession (bitte / danke / ich habe)',
      anchorWord: 'bitte',
      emoji: '🇩🇪',
      descriptionEn: 'Use numbers, polite requests, and "ich habe" in everyday German!',
      descriptionMl: 'ജർമ്മനിൽ നന്ദിയും മര്യാദയും പറയാനുള്ള പ്രധാന വാക്യങ്ങൾ!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'Zwei Kaffee, bitte!',
          meaningMl: 'രണ്ട് കാപ്പി തരൂ, പ്ലീസ്! (Two coffees, please!)',
          meaningTa: 'இரண்டு காபி கொடுங்கள், தயவுசெய்து!',
          meaningHi: 'दो कॉफ़ी, कृपया!',
          meaningKn: 'ಎರಡು ಕಾಫಿ, ದಯವಿಟ್ಟು!',
          anchorWord: 'bitte',
          tip: 'bitte = please / you are welcome.',
        ),
        UsefulPhraseItem(
          phraseEn: 'Vielen Dank!',
          meaningMl: 'വളരെ നന്ദി! (Thank you very much!)',
          meaningTa: 'மிக்க நன்றி!',
          meaningHi: 'बहुत धन्यवाद!',
          meaningKn: 'ತುಂಬಾ ಧನ್ಯವಾದಗಳು!',
          anchorWord: 'Dank',
          tip: 'Vielen Dank = Thank you very much!',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'Im Café (At the Café) ☕',
        'bannerEmoji': '☕ 🇩🇪 📖',
        'paragraphEn':
            'Guten Morgen! Ich bin Lukas. Ich habe ein Buch und zwei Stifte auf dem Tisch. Ich trinke einen Kaffee. Danke!\n'
                'മലയാളം: സുപ്രഭാതം! ഞാൻ ലൂക്കാസ്. മേശപ്പുറത്ത് എനിക്ക് ഒരു പുസ്തകവും രണ്ട് പേനകളുമുണ്ട്. ഞാൻ ഒരു കാപ്പി കുടിക്കുന്നു. നന്ദി!',
        'readAloudTarget': 'Guten Morgen! Ich bin Lukas. Ich habe ein Buch und trinke Kaffee.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 2211,
        baseVerb: 'haben (to have)',
        meaningMl: 'ഉണ്ടായിരിക്കുക (To have)',
        past: 'hatte',
        present: 'habe',
        future: 'werde haben',
        pastSentence: 'Ich hatte Zeit (I had time)',
        presentSentence: 'Ich habe ein Buch (I have a book)',
        futureSentence: 'Ich werde ein Auto haben (I will have a car)',
        rhythmChant: 'hatte → habe → werde haben',
        grammarTrapMl: 'Past: hatte • Present: habe • Future: werde haben',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 2221,
        avatarPrompt: 'Wie geht es dir?',
        avatarPromptMl: 'സുഖമാണോ?',
        expectedReply: 'Mir geht es gut',
        expectedReplyMl: 'എനിക്ക് സുഖമാണ്',
        wordBank: ['Mir', 'geht', 'es', 'gut'],
        topicTag: 'Greeting',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 2231,
        positiveSentence: 'Ich habe ein Buch (I have a book)',
        positiveSentenceMl: 'എനിക്ക് ഒരു പുസ്തകമുണ്ട്',
        negativeSentence: 'Ich habe kein Buch',
        negativeSentenceMl: 'എനിക്ക് പുസ്തകമില്ല (I have no book)',
        ruleTipEn: 'Use "kein" to negate nouns with ein/eine.',
        ruleTipMl: 'ഒരു സാധനം ഇല്ല എന്ന് പറയാൻ "kein" ഉപയോഗിക്കുക.',
        wordBank: ['Ich', 'habe', 'kein', 'Buch'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 2241,
        title: 'Mein Tisch (My Desk)',
        emoji: '📚',
        passageEn: 'Auf meinem Tisch habe ich ein Buch, zwei Stifte und ein Glas Wasser. Das ist sehr gut!',
        passageMl: 'എന്റെ മേശപ്പുറത്ത് ഒരു പുസ്തകവും രണ്ട് പേനകളും ഒരു ഗ്ലാസ് വെള്ളവുമുണ്ട്.',
        speechTipEn: 'Practice numbers eins, zwei, drei!',
        speechTipMl: 'eins, zwei, drei എന്നീ അക്കങ്ങൾ വ്യക്തമായി പറയൂ!',
      ),
    ],
    grammarTimelines: [
      VerbTimelineItem(
        id: 2212,
        baseVerb: 'sein (to be)',
        meaningMl: 'ആയിരിക്കുക (To be)',
        past: 'war',
        present: 'bin / ist',
        future: 'werde sein',
        pastSentence: 'Ich war zu Hause (I was at home)',
        presentSentence: 'Ich bin hier (I am here)',
        futureSentence: 'Ich werde dort sein (I will be there)',
        rhythmChant: 'war → bin → werde sein',
        grammarTrapMl: 'Past: war • Present: bin / ist • Future: werde sein',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 2,
      code: 'Ich bin [X]  +  Ich habe [Y]',
      topic: 'German Identity & Possession Key',
      breakdown: 'Ich bin (I am) • Du bist (You are) • Ich habe (I have)',
      exampleEn: 'Ich bin Lukas und ich habe zwei Bücher!',
      tipMl: '"Ich bin" (ഞാൻ ആണ്), "Ich habe" (എനിക്ക് ഉണ്ട്) — ഇവ രണ്ടുമാണ് Day 2 സീക്രട്ട് കോഡ്!',
      color: Color(0xFF38BDF8),
    ),
    secretDrills: [
      (q: '1. What is "Two (2)" in German?', opts: ['zwei', 'eins', 'drei', 'zehn'], ans: 0),
      (q: '2. How do you say "I have a book"?', opts: ['Ich habe ein Buch', 'Ich bin ein Buch', 'Wie geht es', 'Danke'], ans: 0),
      (q: '3. What does "bitte" mean?', opts: ['Please / You\'re welcome', 'Thank you', 'Water', 'Five'], ans: 0),
      (q: '4. Negate "Ich habe ein Buch":', opts: ['Ich habe kein Buch', 'Ich habe gut Buch', 'Ich bin kein', 'Zwei Buch'], ans: 0),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'de2_atk_1',
        question: 'What is "Five (5)" in German?',
        options: ['fünf', 'vier', 'drei', 'zehn'],
        correctIndex: 0,
        explanation: 'fünf = 5.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'de2_atk_2',
        question: 'Translate "Thank you very much":',
        options: ['Vielen Dank!', 'Guten Morgen!', 'Ich habe', 'Zwei Kaffee'],
        correctIndex: 0,
        explanation: 'Vielen Dank = Thank you very much.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'chat_reply',
      ),
    ],
  );
}
