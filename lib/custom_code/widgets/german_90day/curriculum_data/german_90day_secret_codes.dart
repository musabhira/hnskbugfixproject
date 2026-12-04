import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_syllabus_page.dart';

class GermanSecretCodeItem {
  final int day;
  final String code;
  final String title;
  final String levelTag; // 'A1', 'A2', 'B1', 'B2'
  final String formulaMl;
  final String exampleDe;
  final String exampleMeaning;
  final String quizPrompt;
  final String quizAnswer;
  final List<String> quizOptions;

  const GermanSecretCodeItem({
    required this.day,
    required this.code,
    required this.title,
    required this.levelTag,
    required this.formulaMl,
    required this.exampleDe,
    required this.exampleMeaning,
    required this.quizPrompt,
    required this.quizAnswer,
    required this.quizOptions,
  });
}

/// 🇩🇪 Complete 90-Day German Secret Codes (Days 1–21 A1 Survival + Days 22–90 A2/B1/B2 Mastery)
class German90DaySecretCodes {
  static int secretCodeStepForDay(int day) {
    const spots = <int>[10, 7, 14, 5, 13, 17, 9, 12, 6, 15, 8, 16, 11];
    return spots[(day - 1) % spots.length];
  }

  static const List<GermanSecretCodeItem> _days1To21 = [
    GermanSecretCodeItem(
      day: 1,
      code: 'W=V • V=F • J=Y',
      title: 'German Sound Shift Code',
      levelTag: 'A1',
      formulaMl: 'ജർമ്മനിൽ W = "വ" (Wasser), V = "ഫ" (Vater), J = "യ" (Ja) എന്ന് ഉച്ചരിക്കണം!',
      exampleDe: 'Wasser, Vater, Ja, Straße',
      exampleMeaning: 'വെള്ളം, അച്ഛൻ, അതെ, റോഡ്',
      quizPrompt: 'How is "Vater" pronounced in German?',
      quizAnswer: 'Fater (ഫാത്തർ)',
      quizOptions: ['Fater (ഫാത്തർ)', 'Vater (വാത്തർ)', 'Jater (യാത്തർ)'],
    ),
    GermanSecretCodeItem(
      day: 2,
      code: 'EINS–ZWANZIG (1–20)',
      title: 'Numbers 13–19 "-zehn" Code',
      levelTag: 'A1',
      formulaMl: '13 മുതൽ 19 വരെ: ഒറ്റ അക്കത്തോട് "-zehn" ചേർക്കുക (drei+zehn = 13, vier+zehn = 14). 20 = zwanzig.',
      exampleDe: 'dreizehn, vierzehn, zwanzig',
      exampleMeaning: '13, 14, 20',
      quizPrompt: 'What is 15 in German?',
      quizAnswer: 'fünfzehn',
      quizOptions: ['fünfzehn', 'fünfzig', 'fünf'],
    ),
    GermanSecretCodeItem(
      day: 3,
      code: 'EI = ഐ • IE = ഈ',
      title: 'Twin-Vowel Sound Code',
      levelTag: 'A1',
      formulaMl: 'രണ്ടാമത്തെ അക്ഷരം നോക്കുക! "ei" അവസാനിക്കുന്നത് i-ൽ → "ഐ" (mein). "ie" അവസാനിക്കുന്നത് e-ൽ → "ഈ" (sie).',
      exampleDe: 'mein Buch, sie trinkt',
      exampleMeaning: 'എന്റെ പുസ്തകം, അവൾ കുടിക്കുന്നു',
      quizPrompt: 'How does "ie" in "Bier" sound?',
      quizAnswer: 'ഈ (ee)',
      quizOptions: ['ഈ (ee)', 'ഐ (ai)', 'ഓയ് (oy)'],
    ),
    GermanSecretCodeItem(
      day: 4,
      code: 'E – ST – T – EN',
      title: 'Verb Ending Code',
      levelTag: 'A1',
      formulaMl: 'ich + -e (gehe), du + -st (gehst), er/sie/es + -t (geht), wir/sie + -en (gehen).',
      exampleDe: 'Ich lerne, du lernst, er lernt',
      exampleMeaning: 'ഞാൻ പഠിക്കുന്നു, നീ പഠിക്കുന്നു, അവൻ പഠിക്കുന്നു',
      quizPrompt: 'Choose the correct form: "Du ____ Deutsch."',
      quizAnswer: 'lernst',
      quizOptions: ['lernst', 'lerne', 'lernt'],
    ),
    GermanSecretCodeItem(
      day: 5,
      code: 'V2 = VERB 2nd',
      title: 'The Golden V2 Rule',
      levelTag: 'A1',
      formulaMl: 'സാധാരണ ജർമ്മൻ വാചകത്തിൽ Verb എപ്പോഴും 2-ാം സ്ഥാനത്തായിരിക്കണം! (Heute [1] gehe [2] ich...)',
      exampleDe: 'Heute lerne ich Deutsch.',
      exampleMeaning: 'ഇന്ന് ഞാൻ ജർമ്മൻ പഠിക്കുന്നു.',
      quizPrompt: 'Which position does the verb take in "Morgen ___ wir nach Berlin"?',
      quizAnswer: 'fahren (Position 2)',
      quizOptions: ['fahren (Position 2)', 'Position 1', 'Position 4 (End)'],
    ),
    GermanSecretCodeItem(
      day: 6,
      code: '-UNG/-HEIT=DIE • -CHEN=DAS',
      title: 'der / die / das Gender Code',
      levelTag: 'A1',
      formulaMl: '-ung, -heit, -keit, -schaft അവസാനിച്ചാൽ എപ്പോഴും "die". -chen, -lein അവസാനിച്ചാൽ എപ്പോഴും "das".',
      exampleDe: 'die Wohnung, das Mädchen',
      exampleMeaning: 'ഫ്ലാറ്റ് (die), പെൺകുട്ടി (das)',
      quizPrompt: 'Which article goes with "Freiheit"?',
      quizAnswer: 'die',
      quizOptions: ['die', 'der', 'das'],
    ),
    GermanSecretCodeItem(
      day: 7,
      code: 'NICHT vs KEIN',
      title: 'Negation Secret Code',
      levelTag: 'A1',
      formulaMl: 'Noun-നെ ഇല്ല എന്ന് പറയാൻ "kein" (Ich habe kein Geld). Verb/Adjective-ന് "nicht" (Ich schlafe nicht).',
      exampleDe: 'Ich habe keine Zeit. Das ist nicht gut.',
      exampleMeaning: 'എനിക്ക് സമയമില്ല. അത് നല്ലതല്ല.',
      quizPrompt: 'Fill in: "Ich trinke ____ Kaffee." (Noun)',
      quizAnswer: 'keinen',
      quizOptions: ['keinen', 'nicht', 'nein'],
    ),
    GermanSecretCodeItem(
      day: 8,
      code: 'BIN – BIST – IST – SIND',
      title: '"sein" (To Be) Code',
      levelTag: 'A1',
      formulaMl: 'ich bin, du bist, er/sie/es ist, wir/Sie/sie sind, ihr seid.',
      exampleDe: 'Ich bin müde. Du bist mein Freund.',
      exampleMeaning: 'ഞാൻ ക്ഷീണിതനാണ്. നീ എന്റെ സുഹൃത്താണ്.',
      quizPrompt: 'Complete: "Wir ____ aus Indien."',
      quizAnswer: 'sind',
      quizOptions: ['sind', 'bist', 'ist'],
    ),
    GermanSecretCodeItem(
      day: 9,
      code: 'HABE – HAST – HAT',
      title: '"haben" (To Have) Code',
      levelTag: 'A1',
      formulaMl: 'ich habe, du hast, er/sie/es hat, wir haben, ihr habt.',
      exampleDe: 'Hast du ein Buch? Ja, ich habe ein Buch.',
      exampleMeaning: 'നിന്റെ കയ്യിൽ പുസ്തകം ഉണ്ടോ? ഉണ്ട്.',
      quizPrompt: 'Complete: "Er ____ ein Auto."',
      quizAnswer: 'hat',
      quizOptions: ['hat', 'hast', 'habe'],
    ),
    GermanSecretCodeItem(
      day: 10,
      code: 'W-FRAGE + V2',
      title: '6 Golden Question Words',
      levelTag: 'A1',
      formulaMl: 'Wer (ആര്), Was (എന്ത്), Wo (എവിടെ), Wann (എപ്പോൾ), Wie (എങ്ങനെ), Warum (എന്തുകൊണ്ട്) + Verb 2nd!',
      exampleDe: 'Wo wohnst du? Wie heißt du?',
      exampleMeaning: 'നീ എവിടെ താമസിക്കുന്നു? നിന്റെ പേരെന്ത്?',
      quizPrompt: 'What does "Wann" mean?',
      quizAnswer: 'When (എപ്പോൾ)',
      quizOptions: ['When (എപ്പോൾ)', 'Where (എവിടെ)', 'Who (ആര്)'],
    ),
    GermanSecretCodeItem(
      day: 11,
      code: 'VERB FIRST = YES/NO?',
      title: 'Yes/No Question Flip',
      levelTag: 'A1',
      formulaMl: 'അതെ/അല്ല ചോദ്യങ്ങൾ ചോദിക്കാൻ Verb നേരെ ഒന്നാം സ്ഥാനത്ത് ഇടുക!',
      exampleDe: 'Sprichst du Deutsch? Kommst du mit?',
      exampleMeaning: 'നീ ജർമ്മൻ സംസാരിക്കുമോ? കൂടെ വരുന്നോ?',
      quizPrompt: 'Turn into a question: "Du trinkst Tee."',
      quizAnswer: 'Trinkst du Tee?',
      quizOptions: ['Trinkst du Tee?', 'Du trinkst Tee?', 'Tee trinkst du?'],
    ),
    GermanSecretCodeItem(
      day: 12,
      code: 'MODAL [2] ... [END]',
      title: 'Modal Verb Sandwich Code',
      levelTag: 'A1',
      formulaMl: 'kann / muss / möchte 2-ാം സ്ഥാനത്തും, പ്രധാന ക്രിയ (Infinitive) വാചകത്തിന്റെ ഏറ്റവും അവസാനവും!',
      exampleDe: 'Ich möchte heute Deutsch sprechen.',
      exampleMeaning: 'എനിക്ക് ഇന്ന് ജർമ്മൻ സംസാരിക്കണം.',
      quizPrompt: 'Complete: "Ich kann sehr gut ____."',
      quizAnswer: 'kochen (at end)',
      quizOptions: ['kochen (at end)', 'koche', 'kocht'],
    ),
    GermanSecretCodeItem(
      day: 13,
      code: 'AKKUSATIV: DER → DEN',
      title: 'Direct Object N-Rule',
      levelTag: 'A1',
      formulaMl: 'Akkusativ-ൽ പുല്ലിംഗം (der / ein) മാത്രം "den / einen" ആകും! die, das മാറില്ല.',
      exampleDe: 'Ich kaufe den Apfel / einen Kaffee.',
      exampleMeaning: 'ഞാൻ ആപ്പിൾ / ഒരു കാപ്പി വാങ്ങുന്നു.',
      quizPrompt: 'Pick correct Akkusativ (der Tisch): "Ich sehe ____ Tisch."',
      quizAnswer: 'den',
      quizOptions: ['den', 'der', 'dem'],
    ),
    GermanSecretCodeItem(
      day: 14,
      code: 'MEIN / DEIN + (-E)',
      title: 'Possessive Code',
      levelTag: 'A1',
      formulaMl: 'der/das-ന് mein/dein. die (സ്ത്രീലിംഗം) & Plural-ന് അവസാനം "-e" ചേർക്കുക: meine, deine!',
      exampleDe: 'mein Vater, meine Mutter',
      exampleMeaning: 'എന്റെ അച്ഛൻ, എന്റെ അമ്മ',
      quizPrompt: 'Pick correct possessive (die Tasche): "Das ist ____ Tasche."',
      quizAnswer: 'meine',
      quizOptions: ['meine', 'mein', 'meinen'],
    ),
    GermanSecretCodeItem(
      day: 15,
      code: 'TE – KA – MO – LO',
      title: 'German Word Order Code',
      levelTag: 'A1',
      formulaMl: 'Temporal (എപ്പോൾ) → Kausal (എന്തുകൊണ്ട്) → Modal (എങ്ങനെ) → Lokal (എവിടെ). Time എപ്പോഴും Place-ന് മുൻപ്!',
      exampleDe: 'Ich fahre morgen mit dem Zug nach München.',
      exampleMeaning: 'ഞാൻ നാളെ ട്രെയിനിൽ മ്യൂണിക്കിലേക്ക് പോകുന്നു.',
      quizPrompt: 'In TeKaMoLo, what comes first after the verb?',
      quizAnswer: 'Temporal (Time)',
      quizOptions: ['Temporal (Time)', 'Lokal (Place)', 'Modal (How)'],
    ),
    GermanSecretCodeItem(
      day: 16,
      code: 'PREFIX → END!',
      title: 'Separable Verbs (Trennbar)',
      levelTag: 'A1',
      formulaMl: 'auf-, an-, ein-, mit- എന്നിവയുള്ള ക്രിയകൾ മുറിഞ്ഞ് prefix ഏറ്റവും അവസാനത്തേക്ക് പോകും!',
      exampleDe: 'aufstehen → Ich stehe um 6 Uhr auf.',
      exampleMeaning: 'ഞാൻ 6 മണിക്ക് എഴുന്നേൽക്കുന്നു.',
      quizPrompt: 'Complete (einkaufen): "Wir kaufen heute ____."',
      quizAnswer: 'ein',
      quizOptions: ['ein', 'kaufen', 'auf'],
    ),
    GermanSecretCodeItem(
      day: 17,
      code: 'IMPERATIV: DROP -ST',
      title: 'Instant Command Code',
      levelTag: 'A1',
      formulaMl: 'നീ ചെയ്യൂ (du) എന്ന് പറയാൻ "du"-ഉം "-st"-ഉം കളയുക! (du gehst → Geh! du kommst → Komm!)',
      exampleDe: 'Komm bitte her! Sprich langsam!',
      exampleMeaning: 'ദയവായി ഇങ്ങോട്ട് വരൂ! പതുക്കെ സംസാരിക്കൂ!',
      quizPrompt: 'Imperative of "du trinkst" (Drink!)?',
      quizAnswer: 'Trink!',
      quizOptions: ['Trink!', 'Trinkst!', 'Trinke du!'],
    ),
    GermanSecretCodeItem(
      day: 18,
      code: 'HABEN/SEIN + GE-...-T',
      title: 'Past Tense (Perfekt) Code',
      levelTag: 'A1',
      formulaMl: 'ഭൂതകാലം പറയാൻ: haben (അല്ലെങ്കിൽ ചലനത്തിന് sein) 2-ാം സ്ഥാനത്തും, "ge-...-t" അവസാനവും!',
      exampleDe: 'Ich habe gelernt. Ich bin gefahren.',
      exampleMeaning: 'ഞാൻ പഠിച്ചു. ഞാൻ യാത്ര ചെയ്തു.',
      quizPrompt: 'Past of "machen" with "Ich habe ____":',
      quizAnswer: 'gemacht',
      quizOptions: ['gemacht', 'machte', 'machen'],
    ),
    GermanSecretCodeItem(
      day: 19,
      code: 'DATIV: DER/DAS→DEM • DIE→DER',
      title: 'Dativ "M-R-N" Code',
      levelTag: 'A1',
      formulaMl: 'mit, zu, bei, von, nach എന്നിവ വന്നാൽ Dativ: der/das → dem, die → der, Plural → den + n.',
      exampleDe: 'Ich fahre mit dem Bus zu meiner Oma.',
      exampleMeaning: 'ഞാൻ ബസ്സിൽ മുത്തശ്ശിയുടെ അടുത്തേക്ക് പോകുന്നു.',
      quizPrompt: 'After "mit" (der Zug): "mit ____ Zug"',
      quizAnswer: 'dem',
      quizOptions: ['dem', 'den', 'der'],
    ),
    GermanSecretCodeItem(
      day: 20,
      code: 'WEIL / DASS → VERB LAST',
      title: 'Subordinate Kick-to-End',
      levelTag: 'A1',
      formulaMl: '"weil" (കാരണം), "dass" (എന്ന്) വന്നാൽ ആ വാക്യത്തിലെ Verb നേരെ അവസാനത്തേക്ക് പോകും!',
      exampleDe: 'Ich lerne Deutsch, weil ich in Berlin arbeite.',
      exampleMeaning: 'ഞാൻ ബെർലിനിൽ ജോലി ചെയ്യുന്നതിനാൽ ജർമ്മൻ പഠിക്കുന്നു.',
      quizPrompt: 'Where does "habe" go? "Ich bleibe zu Hause, weil ich keine Zeit ____."',
      quizAnswer: 'habe (at the very end)',
      quizOptions: ['habe (at the very end)', 'right after weil', 'before keine'],
    ),
    GermanSecretCodeItem(
      day: 21,
      code: 'A1 SURVIVAL MASTER',
      title: '21-Day Full Formula Lock',
      levelTag: 'A1',
      formulaMl: 'V2 + der/die/das + TeKaMoLo + Perfekt + weil = നിങ്ങൾ Survival A1 ജർമ്മൻ സ്വന്തമാക്കി!',
      exampleDe: 'Heute habe ich 21 Tage Deutsch geschafft!',
      exampleMeaning: 'ഇന്ന് ഞാൻ 21 ദിവസത്തെ ജർമ്മൻ പൂർത്തിയാക്കി!',
      quizPrompt: 'Which helper verb is used with movement ("gegangen")?',
      quizAnswer: 'sein (ich bin gegangen)',
      quizOptions: ['sein (ich bin gegangen)', 'haben', 'werden'],
    ),
  ];

  static const List<GermanSecretCodeItem> _advanced22To90Templates = [
    GermanSecretCodeItem(
      day: 22,
      code: 'WO=DATIV • WOHIN=AKK',
      title: 'Two-Way Preposition Code',
      levelTag: 'A2',
      formulaMl: 'സ്ഥിരമായി ഒരു സ്ഥലത്ത് (Wo? എവിടെ?) → Dativ. ചലനം (Wohin? എങ്ങോട്ട്?) → Akkusativ.',
      exampleDe: 'Das Buch liegt auf dem Tisch. Ich lege es auf den Tisch.',
      exampleMeaning: 'പുസ്തകം മേശപ്പുറത്താണ് (Dativ). ഞാൻ അത് മേശപ്പുറത്ത് വയ്ക്കുന്നു (Akkusativ).',
      quizPrompt: '"Ich gehe in ____ Kino" (das Kino, Wohin?):',
      quizAnswer: 'das (ins)',
      quizOptions: ['das (ins)', 'dem (im)', 'der'],
    ),
    GermanSecretCodeItem(
      day: 23,
      code: 'WAR / HATTE / KONNTE',
      title: 'Präteritum Story Past',
      levelTag: 'A2',
      formulaMl: 'കഥകളിലും സംഭാഷണത്തിലും "ആയിരുന്നു/ഉണ്ടായിരുന്നു" പറയാൻ: war (was), hatte (had), konnte (could).',
      exampleDe: 'Gestern war ich krank und hatte Fieber.',
      exampleMeaning: 'ഇന്നലെ എനിക്ക് അസുഖവും പനിയും ആയിരുന്നു.',
      quizPrompt: 'Past form of "ich bin" in stories:',
      quizAnswer: 'ich war',
      quizOptions: ['ich war', 'ich hatte', 'ich werde'],
    ),
    GermanSecretCodeItem(
      day: 24,
      code: 'WÜRDE + INFINITIV',
      title: 'Polite Konjunktiv II Code',
      levelTag: 'B1',
      formulaMl: 'വളരെ മാന്യമായി ആഗ്രഹം പറയാൻ "würde / hätte / könnte" 2-ാം സ്ഥാനത്തും ക്രിയ അവസാനവും!',
      exampleDe: 'Ich würde gern einen Kaffee bestellen.',
      exampleMeaning: 'എനിക്ക് ഒരു കാപ്പി ഓർഡർ ചെയ്യാൻ ആഗ്രഹമുണ്ട്.',
      quizPrompt: 'Polite way to say "Could you help me?":',
      quizAnswer: 'Könnten Sie mir helfen?',
      quizOptions: ['Könnten Sie mir helfen?', 'Kann Sie helfen?', 'Werden Sie helfen?'],
    ),
    GermanSecretCodeItem(
      day: 25,
      code: 'UM ... ZU + INFINITIV',
      title: 'Purpose "In Order To" Code',
      levelTag: 'B1',
      formulaMl: '"...വേണ്ടി" എന്ന് പറയാൻ um + ... + zu + ക്രിയ (Infinitive).',
      exampleDe: 'Ich lerne Deutsch, um in Deutschland zu arbeiten.',
      exampleMeaning: 'ജർമ്മനിയിൽ ജോലി ചെയ്യാൻ വേണ്ടി ഞാൻ ജർമ്മൻ പഠിക്കുന്നു.',
      quizPrompt: 'Fill in: "Er spart Geld, ____ ein Auto ____ kaufen."',
      quizAnswer: 'um ... zu',
      quizOptions: ['um ... zu', 'weil ... dass', 'obwohl ... denn'],
    ),
    GermanSecretCodeItem(
      day: 26,
      code: 'WERDEN + PARTIZIP II',
      title: 'Passive Voice (Passiv) Code',
      levelTag: 'B1',
      formulaMl: 'ചെയ്യപ്പെടുന്നു എന്ന് പറയാൻ: wird / werden 2-ാം സ്ഥാനത്ത് + ge-...-t/en അവസാനം!',
      exampleDe: 'Hier wird Deutsch gesprochen.',
      exampleMeaning: 'ഇവിടെ ജർമ്മൻ സംസാരിക്കപ്പെടുന്നു.',
      quizPrompt: 'Complete Passive: "Das Haus ____ gebaut."',
      quizAnswer: 'wird',
      quizOptions: ['wird', 'hat', 'ist'],
    ),
    GermanSecretCodeItem(
      day: 27,
      code: 'OBWOHL vs TROTZDEM',
      title: 'Contrast Connectors Code',
      levelTag: 'B1',
      formulaMl: 'obwohl = Verb അവസാനം. trotzdem = Verb 2-ാം സ്ഥാനത്ത് (ഉടൻ ശേഷം)!',
      exampleDe: 'Obwohl es regnet, gehe ich spazieren.',
      exampleMeaning: 'മഴ പെയ്യുന്നുണ്ടെങ്കിലും ഞാൻ നടക്കാൻ പോകുന്നു.',
      quizPrompt: 'After "Trotzdem", where does the verb go?',
      quizAnswer: 'Right after Trotzdem (Position 2)',
      quizOptions: ['Right after Trotzdem (Position 2)', 'At the very end', 'Never used'],
    ),
    GermanSecretCodeItem(
      day: 28,
      code: 'GENITIV: DES / DER + -S',
      title: 'Possession "Of The" Code',
      levelTag: 'B2',
      formulaMl: 'wegen, während, trotz എന്നിവ വന്നാൽ Genitiv: der/das → des (+s/es), die → der.',
      exampleDe: 'Wegen des Regens bleiben wir hier.',
      exampleMeaning: 'മഴ കാരണം നമ്മൾ ഇവിടെ നിൽക്കുന്നു.',
      quizPrompt: 'Genitiv of "wegen + der Regen":',
      quizAnswer: 'wegen des Regens',
      quizOptions: ['wegen des Regens', 'wegen dem Regen', 'wegen den Regen'],
    ),
  ];

  static GermanSecretCodeItem getForDay(int day) {
    final d = day.clamp(1, 90);
    if (d <= _days1To21.length) {
      return _days1To21[d - 1];
    }
    final tmpl = _advanced22To90Templates[
        (d - _days1To21.length - 1) % _advanced22To90Templates.length];
    final levelTag = d <= 45 ? 'A2' : (d <= 70 ? 'B1' : 'B2');
    return GermanSecretCodeItem(
      day: d,
      code: tmpl.code,
      title: 'Day $d • ${tmpl.title}',
      levelTag: levelTag,
      formulaMl: tmpl.formulaMl,
      exampleDe: tmpl.exampleDe,
      exampleMeaning: tmpl.exampleMeaning,
      quizPrompt: tmpl.quizPrompt,
      quizAnswer: tmpl.quizAnswer,
      quizOptions: tmpl.quizOptions,
    );
  }
}

/// 🔐 Full-Screen Interactive German Secret Code Trainer (Matches English/PSC Secret Code UX)
class GermanSecretCodeFullScreenPage extends StatefulWidget {
  final int day;

  const GermanSecretCodeFullScreenPage({super.key, required this.day});

  static Future<void> open(BuildContext context, {required int day}) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GermanSecretCodeFullScreenPage(day: day),
      ),
    );
  }

  @override
  State<GermanSecretCodeFullScreenPage> createState() =>
      _GermanSecretCodeFullScreenPageState();
}

class _GermanSecretCodeFullScreenPageState
    extends State<GermanSecretCodeFullScreenPage> {
  final FlutterTts _tts = FlutterTts();
  String? _picked;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _tts.setLanguage('de-DE');
    _tts.setSpeechRate(0.46);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  Future<void> _speak(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final item = German90DaySecretCodes.getForDay(widget.day);
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF131A2C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '🔐 GERMAN SECRET CODE • DAY ${item.day}',
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w900,
            fontSize: 15,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Secret Code Formula Hero Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF312E81), Color(0xFF1E1B4B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: const Color(0xFFFFD700), width: 1.8),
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
                            color: const Color(0xFFFFD700),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'CEFR ${item.levelTag}',
                            style: GoogleFonts.outfit(
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.vpn_key_rounded,
                            color: Color(0xFFFFD700), size: 22),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.code,
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFD700),
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.title,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.formulaMl,
                      style: GoogleFonts.inter(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontSize: 13.5,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // German Spoken Example with TTS
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF131A2C),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '🇩🇪 EXAMPLE',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF38BDF8),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.exampleDe,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.exampleMeaning,
                            style: GoogleFonts.inter(
                              color: Colors.white70,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _speak(item.exampleDe),
                      icon: const Icon(Icons.volume_up_rounded,
                          color: Color(0xFFFFD700), size: 28),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Quick Secret Code Check
              Text(
                '⚡ QUICK CHECK',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.quizPrompt,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              ...item.quizOptions.map((opt) {
                final isPicked = _picked == opt;
                final isCorrect = opt == item.quizAnswer;
                Color bg = const Color(0xFF1A2238);
                Color border = Colors.white12;
                if (_answered) {
                  if (isCorrect) {
                    bg = const Color(0xFF065F46);
                    border = const Color(0xFF34D399);
                  } else if (isPicked) {
                    bg = const Color(0xFF7F1D1D);
                    border = const Color(0xFFF87171);
                  }
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _picked = opt;
                        _answered = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: border, width: 1.4),
                      ),
                      child: Text(
                        opt,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

/// 📄 PDF-Style 90-Day German Syllabus & Secret Map (Days 1–21 + Finishing Point + Expert 22–90)
class German90DaySyllabusPage extends StatelessWidget {
  const German90DaySyllabusPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const German90DaySyllabusPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days1To21 = List.generate(
      21,
      (i) => German90DaySecretCodes.getForDay(i + 1),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '📄 90-Day German Syllabus & Secret Map',
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w900,
            fontSize: 15.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'GERMAN PDF SYLLABUS',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Days 1–21 + Expert 22–90',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF047857),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'What You Will Master in 21 Days (A1)',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF0F172A),
                    fontSize: 17.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ആദ്യ 21 ദിവസം കൊണ്ട് ജർമൻ അക്ഷരങ്ങൾ, വാക്കുകൾ, അടിസ്ഥാന വ്യാകരണം & Secret Codes പഠിക്കാം.',
                  style: GoogleFonts.notoSansMalayalam(
                    color: const Color(0xFF475569),
                    fontSize: 12,
                  ),
                ),
                const Divider(height: 22, color: Color(0xFFCBD5E1)),
                ...days1To21.map((item) {
                  final secretStep =
                      German90DaySecretCodes.secretCodeStepForDay(item.day);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1D4ED8),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'DAY ${item.day}',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '🔐 ${item.code} → After Step $secretStep',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF047857),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.title,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF0F172A),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.formulaMl,
                          style: GoogleFonts.notoSansMalayalam(
                            color: const Color(0xFF475569),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
          const Expert90DaySyllabusPdfCard(
            finishHeadline:
                'You Have Learned German A1! (21-Day Survival Complete)',
            finishSubMl:
                'അഭിനന്ദനങ്ങൾ! 21 ദിവസം കൊണ്ട് നിങ്ങൾ ജർമൻ A1 ബേസിക്സ് പഠിച്ചു കഴിഞ്ഞു. ഇനി Goethe A2 മുതൽ B2 വരെയുള്ള Expert Learning (Days 22–90) ഘട്ടമാണ്!',
            trackTitle: 'German',
            phases: [
              ExpertLearningPhase(
                dayRange: 'DAYS 22–30',
                milestoneTag: 'Day 30 Milestone',
                title: 'A2 Core: Perfekt Past Tense, Nebensatz (weil/dass) & Cases',
                outcome:
                    'Master haben/sein past forms, Akkusativ/Dativ pronouns & subordinate word order',
                secretNote: 'A2 Foundation',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 31–45',
                milestoneTag: 'Day 45 Checkpoint',
                title: 'A2+ Workplace, Healthcare, Wohnung & Reflexive Verbs',
                outcome:
                    'Handle German hospital/nursing, apartment hunting & office conversations confidently',
                secretNote: 'Germany Career Pack',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 46–60',
                milestoneTag: 'Day 60 Milestone',
                title: 'B1 Fluency: Konjunktiv II, Passiv & Relativsätze',
                outcome:
                    'Speak politely with würde/könnte/hätte & connect ideas with relative clauses',
                secretNote: 'Goethe B1 Readiness',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 61–75',
                milestoneTag: 'Day 75 Milestone',
                title: 'B1+ / B2 Bridge: Präteritum, Genitiv & Presentation Skills',
                outcome:
                    'Read German news, express arguments & pass B1/B2 speaking simulations',
                secretNote: 'B2 Fluency Booster',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 76–90',
                milestoneTag: 'Day 90 Mastery',
                title: 'B2 Expert Mastery & 90-Day German Grand Finale',
                outcome:
                    'Complete 90-Day German Mastery Certificate & Citadel Victory',
                secretNote: '90-Day German Certificate',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
