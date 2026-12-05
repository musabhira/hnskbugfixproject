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

/// 🇩🇪 German Day 1 Curriculum Adapter for Exact English/Arabic Day 1 15-Step UIs
class GermanDay1EnglishUiData {
  /// 3️⃣ Daily Use Question & Core Words (Step 3 — 10 Essential Question Words)
  static const List<EssentialWordModel> day1DailyUseWords = [
    EssentialWordModel(
      word: 'wie',
      phonetic: '/vee/  •  വി (How)',
      color: Color(0xFF06B6D4),
      meaningMl: 'എങ്ങനെ (How)',
      hindiMeaning: 'कैसे (How)',
      tamilMeaning: 'எப்படி (How)',
      teluguMeaning: 'ఎలా (How)',
      kannadaMeaning: 'ಹೇಗೆ (How)',
      exampleSentence: 'Wie geht es dir? (How are you?)',
    ),
    EssentialWordModel(
      word: 'was',
      phonetic: '/vas/  •  വാസ് (What)',
      color: Color(0xFF38BDF8),
      meaningMl: 'എന്ത് (What)',
      hindiMeaning: 'क्या (What)',
      tamilMeaning: 'என்ன (What)',
      teluguMeaning: 'ఏమిటి (What)',
      kannadaMeaning: 'ಏನು (What)',
      exampleSentence: 'Was ist das? (What is this?)',
    ),
    EssentialWordModel(
      word: 'wer',
      phonetic: '/vehr/  •  വേർ (Who)',
      color: Color(0xFFA855F7),
      meaningMl: 'ആര് (Who)',
      hindiMeaning: 'कौन (Who)',
      tamilMeaning: 'யார் (Who)',
      teluguMeaning: 'ఎవరు (Who)',
      kannadaMeaning: 'ಯಾರು (Who)',
      exampleSentence: 'Wer bist du? (Who are you?)',
    ),
    EssentialWordModel(
      word: 'wo',
      phonetic: '/voh/  •  വോ (Where)',
      color: Color(0xFF10B981),
      meaningMl: 'എവിടെ (Where)',
      hindiMeaning: 'कहाँ (Where)',
      tamilMeaning: 'எங்கே (Where)',
      teluguMeaning: 'ఎక్కడ (Where)',
      kannadaMeaning: 'ಎಲ್ಲಿ (Where)',
      exampleSentence: 'Wo wohnst du? (Where do you live?)',
    ),
    EssentialWordModel(
      word: 'wann',
      phonetic: '/van/  •  വാൻ (When)',
      color: Color(0xFFF59E0B),
      meaningMl: 'എപ്പോൾ (When)',
      hindiMeaning: 'कब (When)',
      tamilMeaning: 'எப்போது (When)',
      teluguMeaning: 'ఎప్పుడు (When)',
      kannadaMeaning: 'ಯಾವಾಗ (When)',
      exampleSentence: 'Wann kommst du? (When are you coming?)',
    ),
    EssentialWordModel(
      word: 'warum',
      phonetic: '/va-room/  •  വാറൂം (Why)',
      color: Color(0xFFEF4444),
      meaningMl: 'എന്തുകൊണ്ട് (Why)',
      hindiMeaning: 'क्यों (Why)',
      tamilMeaning: 'ஏன் (Why)',
      teluguMeaning: 'ఎందుకు (Why)',
      kannadaMeaning: 'ಏಕೆ (Why)',
      exampleSentence: 'Warum lernst du Deutsch? (Why do you learn German?)',
    ),
    EssentialWordModel(
      word: 'welche',
      phonetic: '/vel-che/  •  വെൽഷെ (Which)',
      color: Color(0xFFEC4899),
      meaningMl: 'ഏത് (Which)',
      hindiMeaning: 'कौन सा (Which)',
      tamilMeaning: 'எது (Which)',
      teluguMeaning: 'ఏది (Which)',
      kannadaMeaning: 'ಯಾವುದು (Which)',
      exampleSentence: 'Welche Farbe magst du? (Which color do you like?)',
    ),
    EssentialWordModel(
      word: 'wieviel',
      phonetic: '/vee-feel/  •  വീ ഫീൽ (How much)',
      color: Color(0xFF6366F1),
      meaningMl: 'എത്ര (How much / How many)',
      hindiMeaning: 'कितना (How much)',
      tamilMeaning: 'எவ்வளவு (How much)',
      teluguMeaning: 'ఎంత (How much)',
      kannadaMeaning: 'ಎಷ್ಟು (How much)',
      exampleSentence: 'Wie viel kostet das? (How much does that cost?)',
    ),
    EssentialWordModel(
      word: 'woher',
      phonetic: '/vo-hehr/  •  വോഹേർ (From where)',
      color: Color(0xFF14B8A6),
      meaningMl: 'എവിടെ നിന്ന് (From where)',
      hindiMeaning: 'कहाँ से (From where)',
      tamilMeaning: 'எங்கிருந்து (From where)',
      teluguMeaning: 'ఎక్కడి నుండి (From where)',
      kannadaMeaning: 'ಎಲ್ಲಿಂದ (From where)',
      exampleSentence: 'Woher kommst du? (Where are you from?)',
    ),
    EssentialWordModel(
      word: 'heute',
      phonetic: '/hoy-te/  •  ഹോയ്‌റ്റെ (Today)',
      color: Color(0xFF8B5CF6),
      meaningMl: 'ഇന്ന് (Today)',
      hindiMeaning: 'आज (Today)',
      tamilMeaning: 'இன்று (Today)',
      teluguMeaning: 'ఈరోజు (Today)',
      kannadaMeaning: 'ಇಂದು (Today)',
      exampleSentence: 'Heute lerne ich Deutsch! (Today I learn German!)',
    ),
  ];

  /// 2️⃣ German Spelling Master Words (Step 2 — 10 Core Words)
  static const List<EssentialWordModel> day1SpellingWords = [
    EssentialWordModel(
      word: 'hallo',
      phonetic: '/ha-lo/  •  ഹലോ',
      color: Color(0xFF10B981),
      meaningMl: 'ഹലോ (Hello)',
      hindiMeaning: 'नमस्ते',
      tamilMeaning: 'வணக்கம்',
      teluguMeaning: 'హలో',
      kannadaMeaning: 'ನಮಸ್ಕಾರ',
      exampleSentence: 'Hallo! Wie geht es dir?',
    ),
    EssentialWordModel(
      word: 'danke',
      phonetic: '/dang-ke/  •  ദാൻകെ',
      color: Color(0xFF38BDF8),
      meaningMl: 'നന്ദി (Thank you)',
      hindiMeaning: 'धन्यवाद',
      tamilMeaning: 'நன்றி',
      teluguMeaning: 'ధన్యవాదాలు',
      kannadaMeaning: 'ಧನ್ಯವಾದ',
      exampleSentence: 'Danke schön, mein Freund!',
    ),
    EssentialWordModel(
      word: 'bitte',
      phonetic: '/bi-te/  •  ബിറ്റെ',
      color: Color(0xFFA855F7),
      meaningMl: 'ദയവായി / സ്വാഗതം (Please)',
      hindiMeaning: 'कृपया',
      tamilMeaning: 'தயவுசெய்து',
      teluguMeaning: 'దయచేసి',
      kannadaMeaning: 'ದಯವಿಟ್ಟು',
      exampleSentence: 'Ein Wasser, bitte!',
    ),
    EssentialWordModel(
      word: 'guten',
      phonetic: '/goo-ten/  •  ഗൂട്ടൻ',
      color: Color(0xFFF59E0B),
      meaningMl: 'നല്ല (Good)',
      hindiMeaning: 'अच्छा',
      tamilMeaning: 'நல்ல',
      teluguMeaning: 'మంచి',
      kannadaMeaning: 'ಒಳ್ಳೆಯ',
      exampleSentence: 'Guten Morgen!',
    ),
    EssentialWordModel(
      word: 'morgen',
      phonetic: '/mor-gen/  •  മോർഗൻ',
      color: Color(0xFFEF4444),
      meaningMl: 'രാവിലെ / നാളെ (Morning)',
      hindiMeaning: 'सुबह',
      tamilMeaning: 'காலை',
      teluguMeaning: 'ఉదయం',
      kannadaMeaning: 'ಬೆಳಿಗ್ಗೆ',
      exampleSentence: 'Guten Morgen, Anna!',
    ),
    EssentialWordModel(
      word: 'wasser',
      phonetic: '/va-ser/  •  വാസർ',
      color: Color(0xFF06B6D4),
      meaningMl: 'വെള്ളം (Water)',
      hindiMeaning: 'पानी',
      tamilMeaning: 'தண்ணீர்',
      teluguMeaning: 'నీరు',
      kannadaMeaning: 'ನೀರು',
      exampleSentence: 'Ich trinke kaltes Wasser.',
    ),
    EssentialWordModel(
      word: 'haus',
      phonetic: '/hows/  •  ഹൗസ്',
      color: Color(0xFF3B82F6),
      meaningMl: 'വീട് (House)',
      hindiMeaning: 'घर',
      tamilMeaning: 'வீடு',
      teluguMeaning: 'ఇల్లు',
      kannadaMeaning: 'ಮನೆ',
      exampleSentence: 'Das ist mein Haus.',
    ),
    EssentialWordModel(
      word: 'buch',
      phonetic: '/bookh/  •  ബൂഖ്',
      color: Color(0xFFEC4899),
      meaningMl: 'പുസ്തകം (Book)',
      hindiMeaning: 'किताब',
      tamilMeaning: 'புத்தகம்',
      teluguMeaning: 'పుస్తకం',
      kannadaMeaning: 'ಪುಸ್ತಕ',
      exampleSentence: 'Ich lese ein Buch.',
    ),
    EssentialWordModel(
      word: 'freund',
      phonetic: '/froynd/  •  ഫ്രോയ്ൻഡ്',
      color: Color(0xFF14B8A6),
      meaningMl: 'സുഹൃത്ത് (Friend)',
      hindiMeaning: 'दोस्त',
      tamilMeaning: 'நண்பர்',
      teluguMeaning: 'స్నేహితుడు',
      kannadaMeaning: 'ಗೆಳೆಯ',
      exampleSentence: 'Er ist mein Freund.',
    ),
    EssentialWordModel(
      word: 'schule',
      phonetic: '/shoo-le/  •  ഷൂലെ',
      color: Color(0xFF8B5CF6),
      meaningMl: 'സ്കൂൾ (School)',
      hindiMeaning: 'स्कूल',
      tamilMeaning: 'பள்ளி',
      teluguMeaning: 'పాఠశాల',
      kannadaMeaning: 'ಶಾಲೆ',
      exampleSentence: 'Ich gehe in die Schule.',
    ),
  ];

  /// 3️⃣ German Sentence Builder Rounds (Step 3 — 10 Sentences)
  static const List<SentenceChallengeRound> day1SentenceRounds = [
    SentenceChallengeRound(
      id: 701,
      sentence: 'Mir geht es gut',
      translationMl: 'ഞാൻ സുഖമായിരിക്കുന്നു (I am fine)',
      translationHi: 'मैं ठीक हूँ',
      translationTa: 'நான் நலமாக இருக்கிறேன்',
      hint: 'Mir geht es gut — I am doing well',
      tiles: [
        SentenceTileData(id: 'g1_1', word: 'Mir', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g1_2', word: 'geht', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g1_3', word: 'es', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'g1_4', word: 'gut', colorType: SentenceTileColor.magenta),
      ],
    ),
    SentenceChallengeRound(
      id: 702,
      sentence: 'Wie heißt du?',
      translationMl: 'നിന്റെ പേരെന്താണ്? (What is your name?)',
      translationHi: 'तुम्हारा नाम क्या है?',
      translationTa: 'உன் பெயர் என்ன?',
      hint: 'Wie heißt du? — What is your name?',
      tiles: [
        SentenceTileData(id: 'g2_1', word: 'Wie', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g2_2', word: 'heißt', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g2_3', word: 'du?', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 703,
      sentence: 'Ich heiße Lukas',
      translationMl: 'എന്റെ പേര് ലൂക്കാസ് എന്നാണ് (My name is Lukas)',
      translationHi: 'मेरा नाम लूकास है',
      translationTa: 'என் பெயர் லூக்காஸ்',
      hint: 'Ich heiße Lukas — My name is Lukas',
      tiles: [
        SentenceTileData(id: 'g3_1', word: 'Ich', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'g3_2', word: 'heiße', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g3_3', word: 'Lukas', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 704,
      sentence: 'Woher kommst du?',
      translationMl: 'നീ എവിടെ നിന്നാണ് വരുന്നത്?',
      translationHi: 'तुम कहाँ से हो?',
      translationTa: 'நீ எங்கிருந்து வருகிறாய்?',
      hint: 'Woher kommst du? — Where are you from?',
      tiles: [
        SentenceTileData(id: 'g4_1', word: 'Woher', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g4_2', word: 'kommst', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g4_3', word: 'du?', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 705,
      sentence: 'Ich komme aus Indien',
      translationMl: 'ഞാൻ ഇന്ത്യയിൽ നിന്നാണ് വരുന്നത്',
      translationHi: 'मैं भारत से हूँ',
      translationTa: 'நான் இந்தியாவிலிருந்து வருகிறேன்',
      hint: 'Ich komme aus Indien — I come from India',
      tiles: [
        SentenceTileData(id: 'g5_1', word: 'Ich', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g5_2', word: 'komme', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g5_3', word: 'aus Indien', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 706,
      sentence: 'Vielen Dank mein Freund',
      translationMl: 'വളരെയധികം നന്ദി സുഹൃത്തേ',
      translationHi: 'बहुत धन्यवाद मेरे दोस्त',
      translationTa: 'மிக்க நன்றி நண்பரே',
      hint: 'Vielen Dank mein Freund — Thank you very much',
      tiles: [
        SentenceTileData(id: 'g6_1', word: 'Vielen', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'g6_2', word: 'Dank', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g6_3', word: 'mein Freund', colorType: SentenceTileColor.magenta),
      ],
    ),
    SentenceChallengeRound(
      id: 707,
      sentence: 'Das ist mein Haus',
      translationMl: 'ഇത് എന്റെ വീടാണ്',
      translationHi: 'यह मेरा घर है',
      translationTa: 'இது என் வீடு',
      hint: 'Das ist mein Haus — This is my house',
      tiles: [
        SentenceTileData(id: 'g7_1', word: 'Das', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g7_2', word: 'ist', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g7_3', word: 'mein Haus', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 708,
      sentence: 'Ich trinke kaltes Wasser',
      translationMl: 'ഞാൻ തണുത്ത വെള്ളം കുടിക്കുന്നു',
      translationHi: 'मैं ठंडा पानी पीता हूँ',
      translationTa: 'நான் குளிர்ந்த தண்ணீர் குடிக்கிறேன்',
      hint: 'Ich trinke kaltes Wasser — I drink cold water',
      tiles: [
        SentenceTileData(id: 'g8_1', word: 'Ich', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g8_2', word: 'trinke', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g8_3', word: 'kaltes Wasser', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 709,
      sentence: 'Guten Morgen liebe Freunde',
      translationMl: 'സുപ്രഭാതം പ്രിയ സുഹൃത്തുക്കളേ',
      translationHi: 'सुप्रभात प्यारे दोस्तों',
      translationTa: 'காலை வணக்கம் நண்பர்களே',
      hint: 'Guten Morgen liebe Freunde — Good morning dear friends',
      tiles: [
        SentenceTileData(id: 'g9_1', word: 'Guten', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'g9_2', word: 'Morgen', colorType: SentenceTileColor.cyan),
        SentenceTileData(id: 'g9_3', word: 'liebe Freunde', colorType: SentenceTileColor.magenta),
      ],
    ),
    SentenceChallengeRound(
      id: 710,
      sentence: 'Ich lerne jetzt Deutsch',
      translationMl: 'ഞാൻ ഇപ്പോൾ ജർമ്മൻ പഠിക്കുകയാണ്',
      translationHi: 'मैं अभी जर्मन सीख रहा हूँ',
      translationTa: 'நான் இப்போது ஜெர்மன் கற்கிறேன்',
      hint: 'Ich lerne jetzt Deutsch — I am learning German now',
      tiles: [
        SentenceTileData(id: 'g10_1', word: 'Ich', colorType: SentenceTileColor.magenta),
        SentenceTileData(id: 'g10_2', word: 'lerne', colorType: SentenceTileColor.green),
        SentenceTileData(id: 'g10_3', word: 'jetzt Deutsch', colorType: SentenceTileColor.cyan),
      ],
    ),
  ];

  /// 4️⃣ German Vocabulary Car Drive Checkpoints (Step 4 — 16 Words)
  static const List<Map<String, dynamic>> day1VocabCheckpoints = [
    {'word': 'Hallo', 'meaningEn': 'Hello', 'meaningMl': 'ഹലോ (Hallo)', 'meaningNative': 'ഹലോ (Hello)', 'emoji': '👋', 'sentence': 'Hallo! Wie geht es dir?', 'sentenceMl': 'ഹലോ! സുഖമാണോ?'},
    {'word': 'Danke', 'meaningEn': 'Thank you', 'meaningMl': 'നന്ദി (Danke)', 'meaningNative': 'നന്ദി (Danke)', 'emoji': '🙏', 'sentence': 'Danke schön!', 'sentenceMl': 'വളരെയധികം നന്ദി!'},
    {'word': 'Bitte', 'meaningEn': 'Please / Welcome', 'meaningMl': 'ദയവായി (Bitte)', 'meaningNative': 'ദയവായി (Bitte)', 'emoji': '😊', 'sentence': 'Ein Kaffee, bitte.', 'sentenceMl': 'ദയവായി ഒരു കാപ്പി.'},
    {'word': 'Ich', 'meaningEn': 'I', 'meaningMl': 'ഞാൻ (Ich)', 'meaningNative': 'ഞാൻ (Ich)', 'emoji': '🙋', 'sentence': 'Ich bin Lukas.', 'sentenceMl': 'ഞാൻ ലൂക്കാസ് ആണ്.'},
    {'word': 'Du', 'meaningEn': 'You', 'meaningMl': 'നീ (Du)', 'meaningNative': 'നീ (Du)', 'emoji': '👉', 'sentence': 'Wie heißt du?', 'sentenceMl': 'നിന്റെ പേരെന്താണ്?'},
    {'word': 'Ja', 'meaningEn': 'Yes', 'meaningMl': 'അതെ (Ja)', 'meaningNative': 'അതെ (Ja)', 'emoji': '✅', 'sentence': 'Ja, ich verstehe.', 'sentenceMl': 'അതെ, എനിക്ക് മനസ്സിലായി.'},
    {'word': 'Nein', 'meaningEn': 'No', 'meaningMl': 'ഇല്ല / അല്ല (Nein)', 'meaningNative': 'ഇല്ല (Nein)', 'emoji': '❌', 'sentence': 'Nein, danke.', 'sentenceMl': 'വേണ്ട, നന്ദി.'},
    {'word': 'Gut', 'meaningEn': 'Good / Fine', 'meaningMl': 'നല്ലത് / സുഖം (Gut)', 'meaningNative': 'നല്ലത് (Gut)', 'emoji': '🌟', 'sentence': 'Mir geht es gut.', 'sentenceMl': 'എനിക്ക് സുഖമാണ്.'},
    {'word': 'Morgen', 'meaningEn': 'Morning', 'meaningMl': 'രാവിലെ (Morgen)', 'meaningNative': 'രാവിലെ (Morgen)', 'emoji': '🌅', 'sentence': 'Guten Morgen!', 'sentenceMl': 'സുപ്രഭാതം!'},
    {'word': 'Abend', 'meaningEn': 'Evening', 'meaningMl': 'വൈകുന്നേരം (Abend)', 'meaningNative': 'വൈകുന്നേരം (Abend)', 'emoji': '🌆', 'sentence': 'Guten Abend!', 'sentenceMl': 'ശുഭസായാഹ്നം!'},
    {'word': 'Wasser', 'meaningEn': 'Water', 'meaningMl': 'വെള്ളം (Wasser)', 'meaningNative': 'വെള്ളം (Wasser)', 'emoji': '💧', 'sentence': 'Ich trinke Wasser.', 'sentenceMl': 'ഞാൻ വെള്ളം കുടിക്കുന്നു.'},
    {'word': 'Haus', 'meaningEn': 'House', 'meaningMl': 'വീട് (Haus)', 'meaningNative': 'വീട് (Haus)', 'emoji': '🏠', 'sentence': 'Mein Haus ist groß.', 'sentenceMl': 'എന്റെ വീട് വലുതാണ്.'},
    {'word': 'Buch', 'meaningEn': 'Book', 'meaningMl': 'പുസ്തകം (Buch)', 'meaningNative': 'പുസ്തകം (Buch)', 'emoji': '📖', 'sentence': 'Das Buch ist gut.', 'sentenceMl': 'ഈ പുസ്തകം നല്ലതാണ്.'},
    {'word': 'Freund', 'meaningEn': 'Friend', 'meaningMl': 'സുഹൃത്ത് (Freund)', 'meaningNative': 'സുഹൃത്ത് (Freund)', 'emoji': '🤝', 'sentence': 'Du bist mein Freund.', 'sentenceMl': 'നീ എന്റെ സുഹൃത്താണ്.'},
    {'word': 'Schule', 'meaningEn': 'School', 'meaningMl': 'സ്കൂൾ (Schule)', 'meaningNative': 'സ്കൂൾ (Schule)', 'emoji': '🏫', 'sentence': 'Ich gehe zur Schule.', 'sentenceMl': 'ഞാൻ സ്കൂളിലേക്ക് പോകുന്നു.'},
    {'word': 'Tschüss', 'meaningEn': 'Bye', 'meaningMl': 'ബൈ (Tschüss)', 'meaningNative': 'ബൈ (Tschüss)', 'emoji': '👋', 'sentence': 'Tschüss, bis morgen!', 'sentenceMl': 'ബൈ, നാളെ കാണാം!'},
  ];

  /// 5️⃣ Spoken German Practice Simulator Plan (Step 5 — 10 Exchanges)
  static const DaySpokenSimulatorPlan day1SpokenPlan = DaySpokenSimulatorPlan(
    day: 1,
    topicTitle: 'Spoken German — Day 1 Greetings & Intro',
    topicTitleMl: 'സ്പോക്കൺ ജർമ്മൻ — ദിവസം 1 പരിചയപ്പെടൽ',
    scenarioContext: 'Practice 10 natural German conversations with CyberCat!',
    exchanges: [
      SpokenDialogueExchange(
        stepIndex: 1,
        avatarPrompt: 'Hallo! Guten Morgen!',
        avatarPromptMl: 'ഹലോ! സുപ്രഭാതം!',
        responseOptions: ['Guten Morgen!', 'Nein, danke.', 'Ein Buch.'],
        bestResponseIndex: 0,
        speechTip: 'Reply with "Guten Morgen!" in the morning.',
        responseMeaningMl: 'സുപ്രഭാതം! (Good morning!)',
      ),
      SpokenDialogueExchange(
        stepIndex: 2,
        avatarPrompt: 'Wie geht es dir?',
        avatarPromptMl: 'നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?',
        responseOptions: ['Mir geht es gut, danke!', 'Mein Haus.', 'Tschüss!'],
        bestResponseIndex: 0,
        speechTip: '"Mir geht es gut, danke!" = I am fine, thank you!',
        responseMeaningMl: 'എനിക്ക് സുഖമാണ്, നന്ദി! (I am fine, thank you!)',
      ),
      SpokenDialogueExchange(
        stepIndex: 3,
        avatarPrompt: 'Wie heißt du?',
        avatarPromptMl: 'നിന്റെ പേരെന്താണ്?',
        responseOptions: ['Ich heiße Lukas.', 'Ja, bitte.', 'Guten Abend!'],
        bestResponseIndex: 0,
        speechTip: 'Use "Ich heiße ..." to say "My name is ...".',
        responseMeaningMl: 'എന്റെ പേര് ലൂക്കാസ് എന്നാണ്. (My name is Lukas.)',
      ),
      SpokenDialogueExchange(
        stepIndex: 4,
        avatarPrompt: 'Woher kommst du?',
        avatarPromptMl: 'നീ എവിടെ നിന്നാണ് വരുന്നത്?',
        responseOptions: ['Ich komme aus Indien.', 'Vielen Dank!', 'Wasser, bitte.'],
        bestResponseIndex: 0,
        speechTip: '"Ich komme aus ..." = I come from ...',
        responseMeaningMl: 'ഞാൻ ഇന്ത്യയിൽ നിന്നാണ് വരുന്നത്. (I come from India.)',
      ),
      SpokenDialogueExchange(
        stepIndex: 5,
        avatarPrompt: 'Sprichst du Deutsch?',
        avatarPromptMl: 'നിനക്ക് ജർമ്മൻ സംസാരിക്കാനറിയാമോ?',
        responseOptions: ['Ein bisschen, ich lerne Deutsch.', 'Das Haus ist groß.', 'Guten Tag!'],
        bestResponseIndex: 0,
        speechTip: '"Ein bisschen" = A little bit!',
        responseMeaningMl: 'കുറച്ചൊക്കെ, ഞാൻ ജർമ്മൻ പഠിക്കുകയാണ്. (A little bit, I am learning German.)',
      ),
      SpokenDialogueExchange(
        stepIndex: 6,
        avatarPrompt: 'Möchtest du Wasser trinken?',
        avatarPromptMl: 'നിനക്ക് വെള്ളം കുടിക്കണോ?',
        responseOptions: ['Ja, bitte! Danke schön.', 'Ich heiße Anna.', 'Woher kommst du?'],
        bestResponseIndex: 0,
        speechTip: 'Always add "bitte" (please) and "danke" (thank you).',
        responseMeaningMl: 'അതെ, ദയവായി! വളരെ നന്ദി. (Yes, please! Thank you very much.)',
      ),
      SpokenDialogueExchange(
        stepIndex: 7,
        avatarPrompt: 'Wo wohnst du jetzt?',
        avatarPromptMl: 'നീ ഇപ്പോൾ എവിടെയാണ് താമസിക്കുന്നത്?',
        responseOptions: ['Ich wohne in Berlin.', 'Nein, das Buch.', 'Guten Morgen!'],
        bestResponseIndex: 0,
        speechTip: '"Ich wohne in ..." = I live in ...',
        responseMeaningMl: 'ഞാൻ ബെർലിനിലാണ് താമസിക്കുന്നത്. (I live in Berlin.)',
      ),
      SpokenDialogueExchange(
        stepIndex: 8,
        avatarPrompt: 'Was machst du gern?',
        avatarPromptMl: 'നിനക്ക് എന്താണ് ചെയ്യാൻ ഇഷ്ടം?',
        responseOptions: ['Ich lese gern Bücher.', 'Wie geht es dir?', 'Tschüss!'],
        bestResponseIndex: 0,
        speechTip: '"Ich ... gern" = I like to ...',
        responseMeaningMl: 'എനിക്ക് പുസ്തകങ്ങൾ വായിക്കാൻ ഇഷ്ടമാണ്. (I like to read books.)',
      ),
      SpokenDialogueExchange(
        stepIndex: 9,
        avatarPrompt: 'Freut mich, dich kennenzulernen!',
        avatarPromptMl: 'നിന്നെ പരിചയപ്പെട്ടതിൽ സന്തോഷം!',
        responseOptions: ['Freut mich auch!', 'Ein Glas Wasser.', 'Nein, danke.'],
        bestResponseIndex: 0,
        speechTip: '"Freut mich auch!" = Nice to meet you too!',
        responseMeaningMl: 'എനിക്കും പരിചയപ്പെട്ടതിൽ സന്തോഷം! (Nice to meet you too!)',
      ),
      SpokenDialogueExchange(
        stepIndex: 10,
        avatarPrompt: 'Tschüss! Bis morgen!',
        avatarPromptMl: 'ബൈ! നാളെ കാണാം!',
        responseOptions: ['Tschüss! Bis bald!', 'Guten Morgen!', 'Ich komme aus Indien.'],
        bestResponseIndex: 0,
        speechTip: '"Bis bald!" = See you soon!',
        responseMeaningMl: 'ബൈ! ഉടൻ കാണാം! (Bye! See you soon!)',
      ),
    ],
  );

  /// 6️⃣ Useful German Phrases (Step 6 — 8 Phrases)
  static const DayUsefulPhrases day1UsefulPhrases = DayUsefulPhrases(
    day: 1,
    anchorTheme: 'German Question Starters (Wie / Wo / Woher / Wer)',
    anchorWord: 'Wie',
    emoji: '💬',
    descriptionEn: 'Master 8 essential daily German question & greeting starters!',
    descriptionMl: 'ദിവസവും ഉപയോഗിക്കുന്ന 8 പ്രധാന ജർമ്മൻ ചോദ്യങ്ങളും ആശംസകളും പഠിക്കാം!',
    phrases: [
      UsefulPhraseItem(phraseEn: 'Wie geht es dir heute?', meaningMl: 'ഇന്ന് നിനക്ക് എങ്ങനെയുണ്ട്?', meaningTa: 'இன்று எப்படி இருக்கிறாய்?', meaningHi: 'आज तुम कैसे हो?', meaningKn: 'ಇಂದು ಹೇಗಿದ್ದೀಯಾ?', anchorWord: 'Wie', tip: '"Wie" means How!'),
      UsefulPhraseItem(phraseEn: 'Wer ist das dort?', meaningMl: 'അവിടെ നിൽക്കുന്നത് ആരാണ്?', meaningTa: 'அங்கே இருப்பவர் யார்?', meaningHi: 'वहाँ कौन है?', meaningKn: 'ಅಲ್ಲಿರುವವರು ಯಾರು?', anchorWord: 'Wer', tip: '"Wer" means Who!'),
      UsefulPhraseItem(phraseEn: 'Woher kommst du eigentlich?', meaningMl: 'നീ എവിടെ നിന്നാണ് വരുന്നത്?', meaningTa: 'நீ எங்கிருந்து வருகிறாய்?', meaningHi: 'तुम कहाँ से आ रहे हो?', meaningKn: 'ನೀವು ಎಲ್ಲಿಂದ ಬರುತ್ತಿದ್ದೀರಿ?', anchorWord: 'Woher', tip: '"Woher" means From where!'),
      UsefulPhraseItem(phraseEn: 'Mir geht es sehr gut', meaningMl: 'എനിക്ക് വളരെ സുഖമാണ്', meaningTa: 'நான் மிகவும் நலமாக இருக்கிறேன்', meaningHi: 'मैं बहुत ठीक हूँ', meaningKn: 'ನಾನು ತುಂಬಾ ಚೆನ್ನಾಗಿದ್ದೇನೆ', anchorWord: 'Mir', tip: 'Standard polite reply to "Wie geht es dir?"'),
      UsefulPhraseItem(phraseEn: 'Wie heißt du bitte?', meaningMl: 'ദയവായി നിന്റെ പേരെന്താണ്?', meaningTa: 'உன் பெயர் என்ன?', meaningHi: 'कृपया आपका नाम क्या है?', meaningKn: 'ದಯವಿಟ್ಟು ನಿಮ್ಮ ಹೆಸರೇನು?', anchorWord: 'Wie', tip: 'Always polite to add "bitte".'),
      UsefulPhraseItem(phraseEn: 'Wo ist der Bahnhof bitte?', meaningMl: 'റെയിൽവേ സ്റ്റേഷൻ എവിടെയാണ്?', meaningTa: 'ரயில் நிலையம் எங்கே?', meaningHi: 'रेलवे स्टेशन कहाँ है?', meaningKn: 'ರೈಲ್ವೆ ನಿಲ್ದಾಣ ಎಲ್ಲಿದೆ?', anchorWord: 'Wo', tip: '"Wo" means Where!'),
      UsefulPhraseItem(phraseEn: 'Wie viel kostet das?', meaningMl: 'ഇതിന് എത്ര വിലയാണ്?', meaningTa: 'இதன் விலை என்ன?', meaningHi: 'इसकी कीमत क्या है?', meaningKn: 'ಇದರ ಬೆಲೆ ಎಷ್ಟು?', anchorWord: 'Wie', tip: '"Wie viel" = How much!'),
      UsefulPhraseItem(phraseEn: 'Vielen Dank für deine Hilfe', meaningMl: 'സഹായത്തിന് വളരെയധികം നന്ദി', meaningTa: 'உதவிக்கு மிக்க நன்றி', meaningHi: 'मदद के लिए बहुत धन्यवाद', meaningKn: 'ಸಹಾಯಕ್ಕಾಗಿ ತುಂಬಾ ಧನ್ಯವಾದಗಳು', anchorWord: 'Vielen', tip: '"Vielen Dank" = Thank you very much!'),
    ],
  );

  /// 7️⃣ German Reading Room Passages (Step 7 — 5 Rich Passages)
  static const List<Map<String, dynamic>> day1ReadingPassages = [
    {
      'part': 1,
      'title': 'Ein schöner Morgen in Berlin 🌅',
      'bannerEmoji': '🌅 🏡 ☕',
      'paragraphEn':
          'Guten Morgen, liebe Freunde! Heute ist ein schöner und sonniger Tag. Ich stehe früh auf und trinke ein Glas kaltes Wasser. Danach esse ich Frühstück mit meiner Familie. Unser Haus ist gemütlich und hell. Ich freue mich sehr auf diesen Tag!\n'
              'മലയാളം: സുപ്രഭാതം പ്രിയ സുഹൃത്തുക്കളേ! ഇന്ന് മനോഹരവും വെയിലുള്ളതുമായ ദിവസമാണ്. ഞാൻ നേരത്തെ എഴുന്നേറ്റ് തണുത്ത വെള്ളം കുടിക്കുന്നു.',
      'readAloudTarget': 'Guten Morgen! Heute ist ein schöner Tag. Ich trinke kaltes Wasser.',
    },
    {
      'part': 2,
      'title': 'Mein Freund Lukas in der Bibliothek 📚',
      'bannerEmoji': '🤝 📚 💬',
      'paragraphEn':
          'Das ist mein bester Freund Lukas. Er ist klug und sehr fleißig. Jeden Morgen gehen wir zusammen in die Bibliothek. Dort gibt es viele interessante Bücher. Lukas liest ein Buch über Geschichte, und ich lerne neue deutsche Wörter. Zusammen macht das Lernen viel Spaß!\n'
              'മലയാളം: ഇത് എന്റെ ഉറ്റ സുഹൃത്ത് ലൂക്കാസ് ആണ്. എല്ലാ ദിവസവും രാവിലെ ഞങ്ങൾ ഒരുമിച്ച് ലൈബ്രറിയിൽ പോകുന്നു.',
      'readAloudTarget': 'Das ist mein Freund Lukas. Wir gehen zusammen in die Bibliothek.',
    },
    {
      'part': 3,
      'title': 'Auf dem alten Markt 🛍️',
      'bannerEmoji': '🛍️ 🍎 ☕',
      'paragraphEn':
          'Am Nachmittag gehe ich mit meinem Vater auf den großen Markt. Überall sieht man frisches Obst und bunte Blumen. Ich frage den Verkäufer: Wie viel kosten diese Äpfel? Der Verkäufer lächelt und sagt: Sie sind heute sehr frisch! Wir kaufen Äpfel und trinken heißen Tee.\n'
              'മലയാളം: ഉച്ചയ്ക്ക് ശേഷം ഞാൻ അച്ഛനോടൊപ്പം വലിയ മാർക്കറ്റിൽ പോകുന്നു. ഞങ്ങൾ പുതിയ ആപ്പിൾ വാങ്ങി ചൂടുള്ള ചായ കുടിക്കുന്നു.',
      'readAloudTarget': 'Ich gehe auf den Markt. Wir kaufen frische Äpfel und trinken Tee.',
    },
    {
      'part': 4,
      'title': 'Jeden Tag fünfzehn Minuten Deutsch 💻',
      'bannerEmoji': '💻 ✨ 🚀',
      'paragraphEn':
          'Ich lerne jeden Tag fünfzehn Minuten Deutsch. Am Anfang waren die Wörter neu, aber jetzt sind sie leicht und spannend! Ich höre auf die Aussprache, wiederhole kurze Sätze und spreche mutig mit meinen Freunden.\n'
              'മലയാളം: ഞാൻ ദിവസവും 15 മിനിറ്റ് ജർമ്മൻ പഠിക്കുന്നു. ഇപ്പോൾ അത് വളരെ എളുപ്പവും രസകരവുമാണ്!',
      'readAloudTarget': 'Ich lerne jeden Tag Deutsch. Jetzt sind die Wörter leicht und spannend.',
    },
    {
      'part': 5,
      'title': 'Ein ruhiger Abend zu Hause 🌟',
      'bannerEmoji': '🌟 💧 🙏',
      'paragraphEn':
          'Am Abend sitze ich mit meiner Familie im ruhigen Garten. Wir sprechen über unseren Tag und lachen viel. Ich bin dankbar für meine Gesundheit, meine Familie und meine Freunde. Gute Nacht und bis morgen!\n'
              'മലയാളം: വൈകുന്നേരം ഞാൻ കുടുംബത്തോടൊപ്പം പൂന്തോട്ടത്തിൽ ഇരിക്കുന്നു. ശുഭരാത്രി, നാളെ കാണാം!',
      'readAloudTarget': 'Am Abend sitze ich im Garten. Gute Nacht und bis morgen!',
    },
  ];

  /// 8️⃣ German Verb Timeline Items (Step 8 — 8 Core Verbs)
  static const List<VerbTimelineItem> day1VerbTimelines = [
    VerbTimelineItem(id: 721, baseVerb: 'gehen (പോകുക)', meaningMl: 'പോകുക (To go)', past: 'ging', present: 'geht', future: 'wird gehen', pastSentence: 'Er ging nach Hause.', presentSentence: 'Er geht nach Hause.', futureSentence: 'Er wird nach Hause gehen.', pastMeaningMl: 'പോയി (അവൻ വീട്ടിൽ പോയി)', presentMeaningMl: 'പോകുന്നു (അവൻ വീട്ടിലേക്ക് പോകുന്നു)', futureMeaningMl: 'പോകാൻ പോകുന്നു (അവൻ വീട്ടിലേക്ക് പോകും)', rhythmChant: 'ging → geht → wird gehen', grammarTrapMl: 'Future-ന് "wird + Infinitive" ഉപയോഗിക്കുക!'),
    VerbTimelineItem(id: 722, baseVerb: 'schreiben (എഴുതുക)', meaningMl: 'എഴുതുക (To write)', past: 'schrieb', present: 'schreibt', future: 'wird schreiben', pastSentence: 'Sie schrieb einen Brief.', presentSentence: 'Sie schreibt einen Brief.', futureSentence: 'Sie wird einen Brief schreiben.', pastMeaningMl: 'എഴുതി (അവൾ ഒരു കത്ത് എഴുതി)', presentMeaningMl: 'എഴുതുന്നു (അവൾ ഒരു കത്ത് എഴുതുന്നു)', futureMeaningMl: 'എഴുതാൻ പോകുന്നു (അവൾ ഒരു കത്ത് എഴുതും)', rhythmChant: 'schrieb → schreibt → wird schreiben', grammarTrapMl: 'Past: schrieb • Present: schreibt • Future: wird schreiben'),
    VerbTimelineItem(id: 723, baseVerb: 'trinken (കുടിക്കുക)', meaningMl: 'കുടിക്കുക (To drink)', past: 'trank', present: 'trinkt', future: 'wird trinken', pastSentence: 'Er trank Wasser.', presentSentence: 'Er trinkt Wasser.', futureSentence: 'Er wird Wasser trinken.', pastMeaningMl: 'കുടിച്ചു (അവൻ വെള്ളം കുടിച്ചു)', presentMeaningMl: 'കുടിക്കുന്നു (അവൻ വെള്ളം കുടിക്കുന്നു)', futureMeaningMl: 'കുടിക്കാൻ പോകുന്നു (അവൻ വെള്ളം കുടിക്കും)', rhythmChant: 'trank → trinkt → wird trinken', grammarTrapMl: 'Past: trank • Present: trinkt • Future: wird trinken'),
    VerbTimelineItem(id: 724, baseVerb: 'essen (കഴിക്കുക)', meaningMl: 'കഴിക്കുക (To eat)', past: 'aß', present: 'isst', future: 'wird essen', pastSentence: 'Er aß Brot.', presentSentence: 'Er isst Brot.', futureSentence: 'Er wird Brot essen.', pastMeaningMl: 'കഴിച്ചു (അവൻ ബ്രഡ് കഴിച്ചു)', presentMeaningMl: 'കഴിക്കുന്നു (അവൻ ബ്രഡ് കഴിക്കുന്നു)', futureMeaningMl: 'കഴിക്കാൻ പോകുന്നു (അവൻ ബ്രഡ് കഴിക്കും)', rhythmChant: 'aß → isst → wird essen', grammarTrapMl: 'Past: aß • Present: isst • Future: wird essen'),
    VerbTimelineItem(id: 725, baseVerb: 'lesen (വായിക്കുക)', meaningMl: 'വായിക്കുക (To read)', past: 'las', present: 'liest', future: 'wird lesen', pastSentence: 'Sie las ein Buch.', presentSentence: 'Sie liest ein Buch.', futureSentence: 'Sie wird ein Buch lesen.', pastMeaningMl: 'വായിച്ചു (അവൾ ഒരു പുസ്തകം വായിച്ചു)', presentMeaningMl: 'വായിക്കുന്നു (അവൾ ഒരു പുസ്തകം വായിക്കുന്നു)', futureMeaningMl: 'വായിക്കാൻ പോകുന്നു (അവൾ ഒരു പുസ്തകം വായിക്കും)', rhythmChant: 'las → liest → wird lesen', grammarTrapMl: 'Past: las • Present: liest • Future: wird lesen'),
    VerbTimelineItem(id: 726, baseVerb: 'sehen (കാണുക)', meaningMl: 'കാണുക (To see)', past: 'sah', present: 'sieht', future: 'wird sehen', pastSentence: 'Er sah den Freund.', presentSentence: 'Er sieht den Freund.', futureSentence: 'Er wird den Freund sehen.', pastMeaningMl: 'കണ്ടു (അവൻ സുഹൃത്തിനെ കണ്ടു)', presentMeaningMl: 'കാണുന്നു (അവൻ സുഹൃത്തിനെ കാണുന്നു)', futureMeaningMl: 'കാണാൻ പോകുന്നു (അവൻ സുഹൃത്തിനെ കാണും)', rhythmChant: 'sah → sieht → wird sehen', grammarTrapMl: 'Past: sah • Present: sieht • Future: wird sehen'),
    VerbTimelineItem(id: 727, baseVerb: 'hören (കേൾക്കുക)', meaningMl: 'കേൾക്കുക (To hear)', past: 'hörte', present: 'hört', future: 'wird hören', pastSentence: 'Er hörte Musik.', presentSentence: 'Er hört Musik.', futureSentence: 'Er wird Musik hören.', pastMeaningMl: 'കേട്ടു (അവൻ സംഗീതം കേട്ടു)', presentMeaningMl: 'കേൾക്കുന്നു (അവൻ സംഗീതം കേൾക്കുന്നു)', futureMeaningMl: 'കേൾക്കാൻ പോകുന്നു (അവൻ സംഗീതം കേൾക്കും)', rhythmChant: 'hörte → hört → wird hören', grammarTrapMl: 'Regular verb: hörte → hört → wird hören'),
    VerbTimelineItem(id: 728, baseVerb: 'lernen (പഠിക്കുക)', meaningMl: 'പഠിക്കുക (To learn)', past: 'lernte', present: 'lernt', future: 'wird lernen', pastSentence: 'Er lernte Deutsch.', presentSentence: 'Er lernt Deutsch.', futureSentence: 'Er wird Deutsch lernen.', pastMeaningMl: 'പഠിച്ചു (അവൻ ജർമ്മൻ പഠിച്ചു)', presentMeaningMl: 'പഠിക്കുന്നു (അവൻ ജർമ്മൻ പഠിക്കുന്നു)', futureMeaningMl: 'പഠിക്കാൻ പോകുന്നു (അവൻ ജർമ്മൻ പഠിക്കും)', rhythmChant: 'lernte → lernt → wird lernen', grammarTrapMl: 'Regular verb: lernte → lernt → wird lernen'),
  ];

  /// 9️⃣ German Chat Reply Scenarios (Step 9 — 8 Minimal Scenarios)
  static const List<ChatReplyScenario> day1ChatReplyScenarios = [
    ChatReplyScenario(id: 731, avatarPrompt: 'Wo bist du gerade?', avatarPromptMl: 'നീ ഇപ്പോൾ എവിടെയാണ്?', expectedReply: 'Ich bin zu Hause', expectedReplyMl: 'ഞാൻ വീട്ടിലാണ്', wordBank: ['Ich', 'bin', 'zu', 'Hause'], topicTag: 'Location'),
    ChatReplyScenario(id: 732, avatarPrompt: 'Möchtest du einen Tee?', avatarPromptMl: 'നിനക്ക് ചായ വേണോ?', expectedReply: 'Ja gerne danke', expectedReplyMl: 'അതെ, സന്തോഷത്തോടെ, നന്ദി', wordBank: ['Ja', 'gerne', 'danke'], topicTag: 'Drinks'),
    ChatReplyScenario(id: 733, avatarPrompt: 'Was ist das?', avatarPromptMl: 'ഇതെന്താണ്?', expectedReply: 'Das ist mein Buch', expectedReplyMl: 'ഇത് എന്റെ പുസ്തകമാണ്', wordBank: ['Das', 'ist', 'mein', 'Buch'], topicTag: 'Objects'),
    ChatReplyScenario(id: 734, avatarPrompt: 'Wann kommst du?', avatarPromptMl: 'നീ എപ്പോഴാണ് വരുന്നത്?', expectedReply: 'Ich komme morgen früh', expectedReplyMl: 'ഞാൻ നാളെ രാവിലെ വരാം', wordBank: ['Ich', 'komme', 'morgen', 'früh'], topicTag: 'Time'),
    ChatReplyScenario(id: 735, avatarPrompt: 'Verstehst du das?', avatarPromptMl: 'നിനക്ക് ഇത് മനസ്സിലാകുന്നുണ്ടോ?', expectedReply: 'Ja ich verstehe gut', expectedReplyMl: 'അതെ, എനിക്ക് നന്നായി മനസ്സിലാകുന്നു', wordBank: ['Ja', 'ich', 'verstehe', 'gut'], topicTag: 'Learning'),
    ChatReplyScenario(id: 736, avatarPrompt: 'Wie heißt dein Freund?', avatarPromptMl: 'നിന്റെ സുഹൃത്തിന്റെ പേരെന്താണ്?', expectedReply: 'Er heißt Max', expectedReplyMl: 'അവന്റെ പേര് മാക്സ് എന്നാണ്', wordBank: ['Er', 'heißt', 'Max'], topicTag: 'Friends'),
    ChatReplyScenario(id: 737, avatarPrompt: 'Hast du Hunger?', avatarPromptMl: 'നിനക്ക് വിശക്കുന്നുണ്ടോ?', expectedReply: 'Ja ich möchte essen', expectedReplyMl: 'അതെ, എനിക്ക് കഴിക്കണം', wordBank: ['Ja', 'ich', 'möchte', 'essen'], topicTag: 'Food'),
    ChatReplyScenario(id: 738, avatarPrompt: 'Wie viele Bücher hast du?', avatarPromptMl: 'നിന്റെ കയ്യിൽ എത്ര പുസ്തകങ്ങളുണ്ട്?', expectedReply: 'Ich habe drei Bücher', expectedReplyMl: 'എന്റെ കയ്യിൽ മൂന്ന് പുസ്തകങ്ങളുണ്ട്', wordBank: ['Ich', 'habe', 'drei', 'Bücher'], topicTag: 'Counting'),
  ];

  /// 🔟 German Negative Sentence Rounds (Step 10 — 8 Rounds)
  static const List<NegativeSentenceRound> day1NegativeRounds = [
    NegativeSentenceRound(id: 741, positiveSentence: 'Ich weiß das', positiveSentenceMl: 'എനിക്കതറിയാം', negativeSentence: 'Ich weiß das nicht', negativeSentenceMl: 'എനിക്കതറിയില്ല', ruleTipEn: 'Add "nicht" after the verb/object to negate.', ruleTipMl: 'ക്രിയയ്ക്ക് ശേഷം "nicht" ചേർത്താൽ നെഗറ്റീവ് ആകും!', wordBank: ['Ich', 'weiß', 'das', 'nicht']),
    NegativeSentenceRound(id: 742, positiveSentence: 'Ich habe ein Buch', positiveSentenceMl: 'എനിക്ക് ഒരു പുസ്തകമുണ്ട്', negativeSentence: 'Ich habe kein Buch', negativeSentenceMl: 'എനിക്ക് പുസ്തകമില്ല', ruleTipEn: 'Use "kein" before nouns instead of "ein".', ruleTipMl: '"ein" എന്നതിന് പകരം "kein" ഉപയോഗിക്കുക!', wordBank: ['Ich', 'habe', 'kein', 'Buch']),
    NegativeSentenceRound(id: 743, positiveSentence: 'Ich trinke Kaffee', positiveSentenceMl: 'ഞാൻ കാപ്പി കുടിക്കുന്നു', negativeSentence: 'Ich trinke keinen Kaffee', negativeSentenceMl: 'ഞാൻ കാപ്പി കുടിക്കുന്നില്ല', ruleTipEn: 'Use "keinen" for masculine nouns like Kaffee.', ruleTipMl: '"keinen Kaffee" = കാപ്പി ഇല്ല / കുടിക്കുന്നില്ല.', wordBank: ['Ich', 'trinke', 'keinen', 'Kaffee']),
    NegativeSentenceRound(id: 744, positiveSentence: 'Er ist hier', positiveSentenceMl: 'അവൻ ഇവിടെയുണ്ട്', negativeSentence: 'Er ist nicht hier', negativeSentenceMl: 'അവൻ ഇവിടെയില്ല', ruleTipEn: 'Place "nicht" before "hier" (here).', ruleTipMl: '"nicht hier" = ഇവിടെയില്ല.', wordBank: ['Er', 'ist', 'nicht', 'hier']),
    NegativeSentenceRound(id: 745, positiveSentence: 'Ich bin müde', positiveSentenceMl: 'എനിക്ക് ക്ഷീണമാണ്', negativeSentence: 'Ich bin nicht müde', negativeSentenceMl: 'എനിക്ക് ക്ഷീണമില്ല', ruleTipEn: 'Place "nicht" before adjectives like "müde".', ruleTipMl: '"nicht müde" = ക്ഷീണമില്ല.', wordBank: ['Ich', 'bin', 'nicht', 'müde']),
    NegativeSentenceRound(id: 746, positiveSentence: 'Wir gehen heute', positiveSentenceMl: 'ഞങ്ങൾ ഇന്ന് പോകുന്നു', negativeSentence: 'Wir gehen heute nicht', negativeSentenceMl: 'ഞങ്ങൾ ഇന്ന് പോകുന്നില്ല', ruleTipEn: '"nicht" goes at the end here.', ruleTipMl: '"heute nicht" = ഇന്ന് ഇല്ല.', wordBank: ['Wir', 'gehen', 'heute', 'nicht']),
    NegativeSentenceRound(id: 747, positiveSentence: 'Das ist schwer', positiveSentenceMl: 'ഇത് ബുദ്ധിമുട്ടാണ്', negativeSentence: 'Das ist nicht schwer', negativeSentenceMl: 'ഇത് ബുദ്ധിമുട്ടല്ല', ruleTipEn: '"nicht schwer" = not difficult.', ruleTipMl: '"nicht schwer" = ബുദ്ധിമുട്ടല്ല.', wordBank: ['Das', 'ist', 'nicht', 'schwer']),
    NegativeSentenceRound(id: 748, positiveSentence: 'Sie hat Zeit', positiveSentenceMl: 'അവൾക്ക് സമയമുണ്ട്', negativeSentence: 'Sie hat keine Zeit', negativeSentenceMl: 'അവൾക്ക് സമയമില്ല', ruleTipEn: 'Use "keine" for feminine nouns like Zeit.', ruleTipMl: '"keine Zeit" = സമയമില്ല.', wordBank: ['Sie', 'hat', 'keine', 'Zeit']),
  ];

  /// 1️⃣1️⃣ German Mini Speech Topics (Step 11 — 6 Topics)
  static const List<MiniSpeechTopic> day1MiniSpeechTopics = [
    MiniSpeechTopic(id: 751, title: 'Mich vorstellen (Self-Introduction)', emoji: '👋', passageEn: 'Hallo! Ich heiße Lukas. Ich komme aus Indien. Mir geht es gut!', passageMl: 'ഹലോ! എന്റെ പേര് ലൂക്കാസ്. ഞാൻ ഇന്ത്യയിൽ നിന്നാണ്. എനിക്ക് സുഖമാണ്!', speechTipEn: 'Speak clearly and smile while introducing yourself.', speechTipMl: 'വ്യക്തമായി സ്വയം പരിചയപ്പെടുത്തൂ.'),
    MiniSpeechTopic(id: 752, title: 'Im Café (At the Café)', emoji: '☕', passageEn: 'Guten Tag! Ich möchte einen Tee, bitte. Vielen Dank!', passageMl: 'നമസ്കാരം! ദയവായി എനിക്ക് ഒരു ചായ തരൂ. വളരെയധികം നന്ദി!', speechTipEn: '"Ich möchte..." is polite for ordering.', speechTipMl: '"Ich möchte..." എന്നാൽ എനിക്ക് വേണം.'),
    MiniSpeechTopic(id: 753, title: 'Mit meinem Freund (With My Friend)', emoji: '🤝', passageEn: 'Wie geht es dir? Das ist mein Buch. Bis morgen!', passageMl: 'സുഖമാണോ? ഇത് എന്റെ പുസ്തകമാണ്. നാളെ കാണാം!', speechTipEn: 'Say "Bis morgen!" when parting.', speechTipMl: '"Bis morgen!" = നാളെ കാണാം!'),
    MiniSpeechTopic(id: 754, title: 'Zu Hause (At Home)', emoji: '🏡', passageEn: 'Das ist mein Haus. Es ist groß und schön. Ich liebe meine Familie.', passageMl: 'ഇത് എന്റെ വീടാണ്. ഇത് വലുതും മനോഹരവുമാണ്. ഞാൻ കുടുംബത്തെ സ്നേഹിക്കുന്നു.', speechTipEn: '"Ich liebe..." = I love...', speechTipMl: '"Ich liebe..." = ഞാൻ സ്നേഹിക്കുന്നു.'),
    MiniSpeechTopic(id: 755, title: 'Auf dem Markt (At the Market)', emoji: '🛍️', passageEn: 'Wie viel kostet das? Ich möchte kaltes Wasser, bitte.', passageMl: 'ഇതിന് എത്ര വിലയാണ്? എനിക്ക് തണുത്ത വെള്ളം വേണം.', speechTipEn: '"Wie viel kostet das?" = How much is this?', speechTipMl: 'വില ചോദിക്കാൻ "Wie viel kostet das?" ഉപയോഗിക്കുക.'),
    MiniSpeechTopic(id: 756, title: 'Deutsch lernen (Learning German)', emoji: '🌟', passageEn: 'Ich lerne jeden Tag Deutsch. Deutsch macht viel Spaß!', passageMl: 'ഞാൻ ദിവസവും ജർമ്മൻ പഠിക്കുന്നു. ജർമ്മൻ പഠിക്കുന്നത് രസകരമാണ്!', speechTipEn: 'Practice this daily!', speechTipMl: 'ദിവസവും ഉറക്കെ പറഞ്ഞു നോക്കൂ!'),
  ];

  /// 1️⃣2️⃣ German Verb Conjugation Timeline (Step 12 — ich / du / er, 6 Rounds)
  static const List<VerbTimelineItem> day1GrammarTimelines = [
    VerbTimelineItem(id: 761, baseVerb: 'sein (ആകുക - To be)', meaningMl: 'ich bin • du bist • er ist', past: 'bin', present: 'bist', future: 'ist', pastLabel: 'ich (ഞാൻ)', presentLabel: 'du (നീ)', futureLabel: 'er (അവൻ)', pastSentence: 'ich bin (ഞാൻ ആണ്)', presentSentence: 'du bist (നീ ആണ്)', futureSentence: 'er ist (അവൻ ആണ്)', rhythmChant: 'ich bin → du bist → er ist', grammarTrapMl: 'ich bin • du bist • er/sie/es ist!'),
    VerbTimelineItem(id: 762, baseVerb: 'haben (ഉണ്ടാകുക - To have)', meaningMl: 'ich habe • du hast • er hat', past: 'habe', present: 'hast', future: 'hat', pastLabel: 'ich (ഞാൻ)', presentLabel: 'du (നീ)', futureLabel: 'er (അവൻ)', pastSentence: 'ich habe (എനിക്കുണ്ട്)', presentSentence: 'du hast (നിനക്കുണ്ട്)', futureSentence: 'er hat (അവനുണ്ട്)', rhythmChant: 'ich habe → du hast → er hat', grammarTrapMl: 'ich habe • du hast • er hat!'),
    VerbTimelineItem(id: 763, baseVerb: 'gehen (പോകുക)', meaningMl: 'ich gehe • du gehst • er geht', past: 'gehe', present: 'gehst', future: 'geht', pastLabel: 'ich (ഞാൻ)', presentLabel: 'du (നീ)', futureLabel: 'er (അവൻ)', pastSentence: 'ich gehe (ഞാൻ പോകുന്നു)', presentSentence: 'du gehst (നീ പോകുന്നു)', futureSentence: 'er geht (അവൻ പോകുന്നു)', rhythmChant: '-e (ich) → -st (du) → -t (er)', grammarTrapMl: 'രഹസ്യ കോഡ്: ich (-e) • du (-st) • er (-t)!'),
    VerbTimelineItem(id: 764, baseVerb: 'lernen (പഠിക്കുക)', meaningMl: 'ich lerne • du lernst • er lernt', past: 'lerne', present: 'lernst', future: 'lernt', pastLabel: 'ich (ഞാൻ)', presentLabel: 'du (നീ)', futureLabel: 'er (അവൻ)', pastSentence: 'ich lerne', presentSentence: 'du lernst', futureSentence: 'er lernt', rhythmChant: 'lerne → lernst → lernt', grammarTrapMl: 'അവസാന അക്ഷരങ്ങൾ: -e • -st • -t!'),
    VerbTimelineItem(id: 765, baseVerb: 'trinken (കുടിക്കുക)', meaningMl: 'ich trinke • du trinkst • er trinkt', past: 'trinke', present: 'trinkst', future: 'trinkt', pastLabel: 'ich (ഞാൻ)', presentLabel: 'du (നീ)', futureLabel: 'er (അവൻ)', pastSentence: 'ich trinke', presentSentence: 'du trinkst', futureSentence: 'er trinkt', rhythmChant: 'trinke → trinkst → trinkt', grammarTrapMl: 'ich (-e) • du (-st) • er (-t)!'),
    VerbTimelineItem(id: 766, baseVerb: 'kommen (വരുക)', meaningMl: 'ich komme • du kommst • er kommt', past: 'komme', present: 'kommst', future: 'kommt', pastLabel: 'ich (ഞാൻ)', presentLabel: 'du (നീ)', futureLabel: 'er (അവൻ)', pastSentence: 'ich komme', presentSentence: 'du kommst', futureSentence: 'er kommt', rhythmChant: 'komme → kommst → kommt', grammarTrapMl: 'ich (-e) • du (-st) • er (-t)!'),
  ];

  /// 1️⃣3️⃣ German House Attack Questions (Step 13 — 5 Questions)
  static const List<HouseShieldQuestion> day1HouseAttackQuestions = [
    HouseShieldQuestion(id: 'de_atk_1', question: 'What does "Mir geht es gut" mean?', options: ['I am doing well', 'Who are you?', 'Good night', 'Where is the house?'], correctIndex: 0, explanation: 'Mir geht es gut = I am fine / doing well.', category: 'vocab', trapType: 'vocab_gate', gameFormat: 'chat_reply'),
    HouseShieldQuestion(id: 'de_atk_2', question: 'How do you say "Who is that?" in German?', options: ['Wer ist das?', 'Wie geht es?', 'Woher kommst du?', 'Was ist das?'], correctIndex: 0, explanation: 'Wer = Who.', category: 'grammar', trapType: 'grammar_sentry', gameFormat: 'sentence_builder'),
    HouseShieldQuestion(id: 'de_atk_3', question: 'Choose the correct form for "du" (you) with gehen:', options: ['du gehst', 'du gehe', 'du geht', 'du ging'], correctIndex: 0, explanation: 'du always takes the -st ending: du gehst!', category: 'tense', trapType: 'tense_fortress', gameFormat: 'verb_timeline'),
    HouseShieldQuestion(id: 'de_atk_4', question: 'Which word means "Thank you" in German?', options: ['Danke', 'Bitte', 'Hallo', 'Tschüss'], correctIndex: 0, explanation: 'Danke = Thank you.', category: 'vocab', trapType: 'vocab_gate', gameFormat: 'chat_reply'),
    HouseShieldQuestion(id: 'de_atk_5', question: 'How do you negate "Ich habe ein Buch"?', options: ['Ich habe kein Buch', 'Ich habe ja Buch', 'Ich habe gut Buch', 'Wer habe Buch'], correctIndex: 0, explanation: 'Replace "ein" with "kein" to negate.', category: 'negative', trapType: 'syntax_wall', gameFormat: 'negative_sentence'),
  ];

  /// 🔐 German Day 1 Secret Code & 10 Drills
  static const SecretKeyMnemonic day1SecretKey = SecretKeyMnemonic(
    day: 1,
    code: 'E - ST - T  (ich / du / er)',
    topic: 'German Verb Ending Engine',
    breakdown: 'ich → -e (gehe) • du → -st (gehst) • er/sie/es → -t (geht)',
    exampleEn: 'Ich lerne Deutsch, du lernst Deutsch, er lernt Deutsch!',
    tipMl: 'E-ST-T കോഡ് ഓർത്താൽ ജർമ്മൻ ക്രിയകൾ 100% ഈസി!',
    color: Color(0xFF10B981),
  );

  static const List<({String q, List<String> opts, int ans})> day1SecretDrills = [
    (q: '1. Which ending goes with "ich" (I)?', opts: ['-e (ich gehe)', '-st', '-t', '-en'], ans: 0),
    (q: '2. Which ending goes with "du" (you)?', opts: ['-st (du gehst)', '-e', '-t', '-en'], ans: 0),
    (q: '3. Which ending goes with "er" (he)?', opts: ['-t (er geht)', '-e', '-st', '-en'], ans: 0),
    (q: '4. "Wie ___ du?" (What is your name?)', opts: ['heißt', 'heiße', 'bin', 'bist'], ans: 0),
    (q: '5. "Ich ___ aus Indien."', opts: ['komme', 'kommst', 'kommt', 'bist'], ans: 0),
    (q: '6. How do you say "Thank you" in German?', opts: ['Danke', 'Bitte', 'Hallo', 'Nein'], ans: 0),
    (q: '7. "Ich habe ___ Buch." (no book)', opts: ['kein', 'nicht', 'ein', 'gut'], ans: 0),
    (q: '8. What does "Wer" mean in German?', opts: ['Who', 'Where', 'How', 'What'], ans: 0),
    (q: '9. "Ich ___ Lukas." (I am Lukas)', opts: ['bin', 'bist', 'ist', 'habe'], ans: 0),
    (q: '10. Which Secret Code unlocks Day 1 Verbs?', opts: ['E - ST - T (ich / du / er)', 'A.A.K', 'H.S.I', 'P.S.C'], ans: 0),
  ];
}
