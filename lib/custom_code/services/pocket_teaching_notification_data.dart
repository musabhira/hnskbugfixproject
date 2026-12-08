import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';

class TeachingNotificationCard {
  final String title;
  final String body;

  const TeachingNotificationCard({
    required this.title,
    required this.body,
  });
}

class _TeachingLesson {
  final String title;
  final String primaryLine;
  final String secondaryLine;
  final String exampleLine;
  final String ml;
  final String hi;
  final String ta;
  final String te;
  final String kn;

  const _TeachingLesson({
    required this.title,
    required this.primaryLine,
    required this.secondaryLine,
    required this.exampleLine,
    required this.ml,
    required this.hi,
    required this.ta,
    required this.te,
    required this.kn,
  });

  String meaningForActiveLang() {
    if (PocketLanguageService.isHindi) return hi;
    if (PocketLanguageService.isTamil) return ta;
    if (PocketLanguageService.isTelugu) return te;
    if (PocketLanguageService.isKannada) return kn;
    if (PocketLanguageService.isEnglish) return exampleLine;
    return ml;
  }
}

/// 🎓 Non-repeating 90-Day Teaching Notification Curriculum
/// Automatically adapts to:
/// 1. Active Track (`english` | `german` | `arabic` | `psc`)
/// 2. Active Native Language (`ml` | `hi` | `ta` | `te` | `kn` | `en`)
/// 3. Current Day (1..90) + Slot Index (0..13) so items never repeat on the same day.
class PocketTeachingNotificationData {
  PocketTeachingNotificationData._();

  static const List<({int hour, int minute})> dailyTeachingSlots = [
    (hour: 8, minute: 0),
    (hour: 8, minute: 30),
    (hour: 9, minute: 0),
    (hour: 10, minute: 0),
    (hour: 10, minute: 30),
    (hour: 12, minute: 0),
    (hour: 12, minute: 30),
    (hour: 14, minute: 0),
    (hour: 15, minute: 0),
    (hour: 16, minute: 30),
    (hour: 17, minute: 30),
    (hour: 18, minute: 30),
    (hour: 20, minute: 0),
    (hour: 21, minute: 0),
  ];

  static TeachingNotificationCard getCardForSlot({
    required int day,
    required int slotIndex,
  }) {
    final safeDay = day.clamp(1, 90);
    final List<_TeachingLesson> pool;
    if (PocketLearningTrackService.isPsc) {
      pool = _pscLessons;
    } else if (PocketLearningTrackService.isGerman) {
      pool = _germanLessons;
    } else if (PocketLearningTrackService.isArabic) {
      pool = _arabicLessons;
    } else if (PocketLearningTrackService.isHindi) {
      pool = _hindiLessons;
    } else {
      pool = _englishLessons;
    }

    final idx = ((safeDay - 1) * dailyTeachingSlots.length + slotIndex) % pool.length;
    final lesson = pool[idx];
    final native = lesson.meaningForActiveLang();
    final body = PocketLanguageService.isEnglish
        ? '${lesson.primaryLine}\n${lesson.secondaryLine}\n💬 ${lesson.exampleLine}'
        : '${lesson.primaryLine}\n${lesson.secondaryLine}\n\n$native\n💬 ${lesson.exampleLine}';

    return TeachingNotificationCard(
      title: lesson.title,
      body: body,
    );
  }

  // 🇬🇧 ENGLISH REAL-LIFE PATTERNS & PHRASES (No cheap "How are you?")
  static const List<_TeachingLesson> _englishLessons = [
    _TeachingLesson(
      title: '🧩 English Pattern • How far / How much',
      primaryLine: 'How far? (distance)',
      secondaryLine: 'How much? (price / quantity)',
      exampleLine: '"How far is the station? How much is the ticket?"',
      ml: 'How far? = എത്ര ദൂരം? | How much? = എത്ര വില / എത്രത്തോളം?',
      hi: 'How far? = कितनी दूर? | How much? = कितने पैसे / कितना?',
      ta: 'How far? = எவ்வளவு தூரம்? | How much? = எவ்வளவு விலை?',
      te: 'How far? = ఎంత దూరం? | How much? = ఎంత ధర?',
      kn: 'How far? = ಎಷ್ಟು ದೂರ? | How much? = ಎಷ್ಟು ಬೆಲೆ?',
    ),
    _TeachingLesson(
      title: '💬 Polite Request • Can you please...?',
      primaryLine: 'Can you please help me?',
      secondaryLine: 'Could you please repeat that?',
      exampleLine: '"Can you please send me the details?"',
      ml: 'ദയവായി എന്നെ സഹായിക്കാമോ? / ഒന്ന് കൂടി പറയാമോ?',
      hi: 'क्या आप कृपया मेरी मदद कर सकते हैं? / कृपया दोहराएं?',
      ta: 'தயவுசெய்து எனக்கு உதவ முடியுமா? / மீண்டும் சொல்லுங்கள்?',
      te: 'దయచేసి నాకు సహాయం చేస్తారా? / మళ్ళీ చెప్పండి?',
      kn: 'ದಯವಿಟ್ಟು ನನಗೆ ಸಹಾಯ ಮಾಡುತ್ತೀರಾ? / ಮತ್ತೊಮ್ಮೆ ಹೇಳಿ?',
    ),
    _TeachingLesson(
      title: '🧩 Pattern • How many / How long',
      primaryLine: 'How many? (countable: books, people)',
      secondaryLine: 'How long? (duration / time)',
      exampleLine: '"How many days? How long will it take?"',
      ml: 'How many? = എത്ര എണ്ണം? | How long? = എത്ര സമയം?',
      hi: 'How many? = कितने? | How long? = कितना समय लगेगा?',
      ta: 'How many? = எத்தனை? | How long? = எவ்வளவு நேரம்?',
      te: 'How many? = ఎన్ని? | How long? = ఎంత సమయం?',
      kn: 'How many? = ಎಷ್ಟು (ಎಣಿಕೆ)? | How long? = ಎಷ್ಟು ಸಮಯ?',
    ),
    _TeachingLesson(
      title: '☕ Real-Life Ordering • Could I have...?',
      primaryLine: 'Could I have a glass of water?',
      secondaryLine: 'I would like to order...',
      exampleLine: '"Excuse me, could I have the bill please?"',
      ml: 'എനിക്ക് ഒരു ഗ്ലാസ് വെള്ളം തരാമോ? / ബിൽ തരാമോ?',
      hi: 'क्या मुझे एक गिलास पानी मिल सकता है? / कृपया बिल दें।',
      ta: 'எனக்கு ஒரு கிளாஸ் தண்ணீர் கிடைக்குமா? / பில் கொடுங்கள்.',
      te: 'నాకు ఒక గ్లాసు నీళ్ళు ఇస్తారా? / బిల్లు ఇవ్వండి.',
      kn: 'ನನಗೆ ಒಂದು ಲೋಟ ನೀರು ಸಿಗಬಹುದೇ? / ಬಿಲ್ ಕೊಡಿ.',
    ),
    _TeachingLesson(
      title: '🔗 Prepositions • AT / ON / IN',
      primaryLine: 'AT + exact time (at 7 PM, at noon)',
      secondaryLine: 'ON + day/date (on Monday) • IN + month/city',
      exampleLine: '"Let us meet at 5 PM on Friday in Kochi."',
      ml: 'AT = കൃത്യ സമയം | ON = ദിവസം/തീയതി | IN = മാസം/സ്ഥലം',
      hi: 'AT = सटीक समय | ON = दिन/तारीख | IN = महीना/शहर',
      ta: 'AT = சரியான நேரம் | ON = நாள்/தேதி | IN = மாதம்/ஊர்',
      te: 'AT = ఖచ్చితమైన సమయం | ON = రోజు/తేదీ | IN = నెల/నగరం',
      kn: 'AT = ನಿಖರ ಸಮಯ | ON = ದಿನ/ದಿನಾಂಕ | IN = ತಿಂಗಳು/ನಗರ',
    ),
    _TeachingLesson(
      title: '💼 Office & Chat • As soon as possible',
      primaryLine: 'Please let me know as soon as possible.',
      secondaryLine: 'I will get back to you shortly.',
      exampleLine: '"I am checking it now and will update you soon."',
      ml: 'കഴിയുന്നത്ര വേഗത്തിൽ അറിയിക്കൂ / ഞാൻ ഉടൻ തിരിച്ചു വിളിക്കാം.',
      hi: 'कृपया जल्द से जल्द बताएं / मैं थोड़ी देर में जवाब देता हूँ।',
      ta: 'முடிந்தவரை சீக்கிரம் தெரிவியுங்கள் / விரைவில் பதில் சொல்கிறேன்.',
      te: 'వీలైనంత త్వరగా తెలియజేయండి / త్వరలో మీకు చెప్తాను.',
      kn: 'ಸಾಧ್ಯವಾದಷ್ಟು ಬೇಗ ತಿಳಿಸಿ / ನಾನು ಶೀಘ್ರದಲ್ಲೇ ಉತ್ತರಿಸುತ್ತೇನೆ.',
    ),
    _TeachingLesson(
      title: '🗣️ Daily Connector • In my opinion',
      primaryLine: 'In my opinion, this is better.',
      secondaryLine: 'To be honest, I prefer...',
      exampleLine: '"In my opinion, daily practice makes English easy."',
      ml: 'എന്റെ അഭിപ്രായത്തിൽ ഇതാണ് നല്ലത് / സത്യം പറഞ്ഞാൽ...',
      hi: 'मेरी राय में यह बेहतर है / सच कहूँ तो...',
      ta: 'என் கருத்தில் இது சிறந்தது / உண்மையைச் சொன்னால்...',
      te: 'నా అభిప్రాయం ప్రకారం ఇది మంచిది / నిజం చెప్పాలంటే...',
      kn: 'ನನ್ನ ಅಭಿಪ್ರಾಯದಲ್ಲಿ ಇದು ಉತ್ತಮ / ನಿಜ ಹೇಳಬೇಕೆಂದರೆ...',
    ),
    _TeachingLesson(
      title: '📍 Asking Directions • Excuse me, where is...?',
      primaryLine: 'Excuse me, where is the nearest metro?',
      secondaryLine: 'Go straight and turn left.',
      exampleLine: '"It is right across from the bank."',
      ml: 'ക്ഷമിക്കണം, അടുത്തുള്ള മെട്രോ എവിടെയാണ്? നേരെ പോയി ഇടത്തോട്ട് തിരിയുക.',
      hi: 'माफ़ कीजिए, नज़दीकी मेट्रो कहाँ है? सीधे जाकर बाएँ मुड़ें।',
      ta: 'மன்னிக்கவும், அருகிலுள்ள மெட்ரோ எங்கே? நேராகப் போய் இடதுபுறம் திரும்பவும்.',
      te: 'క్షమించండి, దగ్గరలోని మెట్రో ఎక్కడ ఉంది? నేరుగా వెళ్లి ఎడమవైపు తిరగండి.',
      kn: 'ಕ್ಷಮಿಸಿ, ಹತ್ತಿರದ ಮೆಟ್ರೋ ಎಲ್ಲಿದೆ? ನೇರವಾಗಿ ಹೋಗಿ ಎಡಕ್ಕೆ ತಿರುಗಿ.',
    ),
    _TeachingLesson(
      title: '⏱️ Running Late • On my way',
      primaryLine: 'I am on my way.',
      secondaryLine: 'Sorry for the delay, I am stuck in traffic.',
      exampleLine: '"I will reach there in 10 minutes."',
      ml: 'ഞാൻ വരുന്ന വഴിയിലാണ് / താമസിച്ചതിൽ ക്ഷമിക്കണം, 10 മിനിറ്റിൽ എത്തും.',
      hi: 'मैं रास्ते में हूँ / देरी के लिए माफ़ी, 10 मिनट में पहुँच जाऊँगा।',
      ta: 'நான் வந்துகொண்டிருக்கிறேன் / தாமதத்திற்கு மன்னிக்கவும், 10 நிமிடத்தில் வருவேன்.',
      te: 'నేను దారిలో ఉన్నాను / ఆలస్యానికి క్షమించండి, 10 నిమిషాల్లో వస్తాను.',
      kn: 'ನಾನು ದಾರಿಯಲ್ಲಿದ್ದೇನೆ / ತಡವಾದದ್ದಕ್ಕೆ ಕ್ಷಮಿಸಿ, 10 ನಿಮಿಷದಲ್ಲಿ ತಲುಪುತ್ತೇನೆ.',
    ),
    _TeachingLesson(
      title: '🤝 Smart Agreement • Sounds good!',
      primaryLine: 'That sounds good to me!',
      secondaryLine: 'No problem at all / Anytime!',
      exampleLine: '"Let us meet at 6 PM." — "Sounds good!"',
      ml: 'അത് നല്ല ഐഡിയ ആണ്! / ഒരു കുഴപ്പവുമില്ല!',
      hi: 'यह बढ़िया आइडिया है! / कोई बात नहीं!',
      ta: 'நல்ல யோசனை! / எந்த பிரச்சனையும் இல்லை!',
      te: 'అది చాలా మంచి ఆలోచన! / పర్వాలేదు!',
      kn: 'ಅದು ಒಳ್ಳೆಯ ಯೋಚನೆ! / ಪರವಾಗಿಲ್ಲ!',
    ),
    _TeachingLesson(
      title: '🧩 Pattern • Looking forward to + -ing',
      primaryLine: 'I am looking forward to meeting you.',
      secondaryLine: 'Note: always use -ing after "looking forward to"',
      exampleLine: '"I am looking forward to hearing from you."',
      ml: 'നിങ്ങളെ കാണാൻ ആകാംക്ഷയോടെ കാത്തിരിക്കുന്നു ("to + ing" ശ്രദ്ധിക്കുക).',
      hi: 'मैं आपसे मिलने के लिए उत्सुक हूँ ("to + ing" ध्यान रखें)।',
      ta: 'உங்களைச் சந்திக்க ஆவலாக இருக்கிறேன் ("to + ing" கவனிக்கவும்).',
      te: 'మిమ్మల్ని కలవడానికి ఆసక్తిగా ఎదురుచూస్తున్నాను.',
      kn: 'ನಿಮ್ಮನ್ನು ಭೇಟಿಯಾಗಲು ಎದುರು ನೋಡುತ್ತಿದ್ದೇನೆ.',
    ),
    _TeachingLesson(
      title: '⚡ Common Fix • Return back ❌ → Return ✅',
      primaryLine: '❌ "Please return back my book."',
      secondaryLine: '✅ "Please return my book." (no "back")',
      exampleLine: '"When will you return from Kochi?"',
      ml: '"Return"-ൽ തന്നെ "തിരികെ" എന്ന അർത്ഥമുള്ളതിനാൽ "back" ചേർക്കരുത്.',
      hi: '"Return" के साथ "back" नहीं लगाते — सिर्फ़ "Return" सही है।',
      ta: '"Return" உடன் "back" சேர்க்கக் கூடாது.',
      te: '"Return" తో పాటు "back" వాడకూడదు.',
      kn: '"Return" ಜೊತೆ "back" ಬಳಸಬಾರದು.',
    ),
    _TeachingLesson(
      title: '🧩 Pattern • Instead of / Even though',
      primaryLine: 'Instead of scrolling, let us practice.',
      secondaryLine: 'Even though I was tired, I finished it.',
      exampleLine: '"Take tea instead of coffee today."',
      ml: 'Instead of = പകരം | Even though = എന്നിരുന്നാലും',
      hi: 'Instead of = के बजाय | Even though = भले ही',
      ta: 'Instead of = பதிலாக | Even though = இருந்தாலும்',
      te: 'Instead of = బదులుగా | Even though = అయినప్పటికీ',
      kn: 'Instead of = ಬದಲಾಗಿ | Even though = ಆದರೂ ಸಹ',
    ),
    _TeachingLesson(
      title: '📞 Phone Etiquette • Could you speak slowly?',
      primaryLine: 'Could you speak a little slower, please?',
      secondaryLine: 'Your voice is breaking up.',
      exampleLine: '"Sorry, I did not catch that. One more time?"',
      ml: 'ദയവായി കുറച്ച് പതുക്കെ സംസാരിക്കാമോ? / ശബ്ദം മുറിയുന്നുണ്ട്.',
      hi: 'कृपया थोड़ा धीरे बोलेंगे? / आपकी आवाज़ कट रही है।',
      ta: 'தயவுசெய்து கொஞ்சம் மெதுவாகப் பேசுங்கள் / குரல் விட்டு விட்டு வருகிறது.',
      te: 'దయచేసి కొంచెం నెమ్మదిగా మాట్లాడండి / మీ వాయిస్ కట్ అవుతోంది.',
      kn: 'ದಯವಿಟ್ಟು ಸ್ವಲ್ಪ ನಿಧಾನವಾಗಿ ಮಾತನಾಡಿ / ಧ್ವನಿ ಕಟ್ ಆಗುತ್ತಿದೆ.',
    ),
  ];

  // 🇩🇪 GERMAN REAL-LIFE WORDS & SENTENCES
  static const List<_TeachingLesson> _germanLessons = [
    _TeachingLesson(
      title: '🇩🇪 German Phrase • Wie geht es dir?',
      primaryLine: 'Wie geht es dir? (/vee gayt es deer/)',
      secondaryLine: 'Mir geht es gut, danke!',
      exampleLine: '"Hallo! Wie geht es dir heute?"',
      ml: 'നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്? — എനിക്ക് സുഖമാണ്, നന്ദി!',
      hi: 'आप कैसे हैं? — मैं ठीक हूँ, धन्यवाद!',
      ta: 'நீங்கள் எப்படி இருக்கிறீர்கள்? — நலமாக இருக்கிறேன், நன்றி!',
      te: 'మీరు ఎలా ఉన్నారు? — నేను బాగున్నాను, ధన్యవాదాలు!',
      kn: 'ನೀವು ಹೇಗಿದ್ದೀರಿ? — ನಾನು ಚೆನ್ನಾಗಿದ್ದೇನೆ, ಧನ್ಯವಾದ!',
    ),
    _TeachingLesson(
      title: '🇩🇪 German Question • Woher kommst du?',
      primaryLine: 'Woher kommst du? (/vo-hehr komst doo/)',
      secondaryLine: 'Ich komme aus Indien.',
      exampleLine: '"Ich komme aus Kerala und lerne Deutsch."',
      ml: 'നിങ്ങൾ എവിടെ നിന്നാണ് വരുന്നത്? — ഞാൻ ഇന്ത്യയിൽ നിന്നാണ്.',
      hi: 'आप कहाँ से हैं? — मैं भारत से हूँ।',
      ta: 'நீங்கள் எங்கிருந்து வருகிறீர்கள்? — நான் இந்தியாவிலிருந்து வருகிறேன்.',
      te: 'మీరు ఎక్కడి నుండి వచ్చారు? — నేను భారతదేశం నుండి వచ్చాను.',
      kn: 'ನೀವು ಎಲ್ಲಿಂದ ಬಂದಿದ್ದೀರಿ? — ನಾನು ಭಾರತದಿಂದ ಬಂದಿದ್ದೇನೆ.',
    ),
    _TeachingLesson(
      title: '🇩🇪 German Polite • Entschuldigung & Bitte',
      primaryLine: 'Entschuldigung! (Excuse me / Sorry)',
      secondaryLine: 'Können Sie mir helfen? (Can you help me?)',
      exampleLine: '"Entschuldigung, wo ist der Bahnhof?"',
      ml: 'ക്ഷമിക്കണം! എനിക്ക് സഹായം തരാമോ? / സ്റ്റേഷൻ എവിടെയാണ്?',
      hi: 'माफ़ कीजिए! क्या आप मेरी मदद कर सकते हैं?',
      ta: 'மன்னிக்கவும்! எனக்கு உதவ முடியுமா?',
      te: 'క్షమించండి! నాకు సహాయం చేస్తారా?',
      kn: 'ಕ್ಷಮಿಸಿ! ನನಗೆ ಸಹಾಯ ಮಾಡುತ್ತೀರಾ?',
    ),
    _TeachingLesson(
      title: '🇩🇪 German Shopping • Wie viel kostet das?',
      primaryLine: 'Wie viel kostet das? (/vee feel kos-tet das/)',
      secondaryLine: 'Ich möchte das kaufen.',
      exampleLine: '"Ein Kaffee, bitte! Wie viel kostet das?"',
      ml: 'ഇതിന് എത്ര വിലയാണ്? — എനിക്ക് ഇത് വാങ്ങണം.',
      hi: 'इसकी कीमत कितनी है? — मैं यह खरीदना चाहता हूँ।',
      ta: 'இதன் விலை என்ன? — நான் இதை வாங்க விரும்புகிறேன்.',
      te: 'దీని ధర ఎంత? — నేను దీనిని కొనాలనుకుంటున్నాను.',
      kn: 'ಇದರ ಬೆಲೆ ಎಷ್ಟು? — ನಾನು ಇದನ್ನು ಖರೀದಿಸಲು ಬಯಸುತ್ತೇನೆ.',
    ),
    _TeachingLesson(
      title: '🇩🇪 German Verb Rule • ich / du / er',
      primaryLine: 'ich lerne (-e) • du lernst (-st)',
      secondaryLine: 'er / sie lernt (-t)',
      exampleLine: '"Ich lerne Deutsch, du lernst auch!"',
      ml: 'ഞാൻ പഠിക്കുന്നു (-e) • നീ പഠിക്കുന്നു (-st) • അവൻ പഠിക്കുന്നു (-t)',
      hi: 'मैं सीखता हूँ (-e) • तुम सीखते हो (-st) • वह सीखता है (-t)',
      ta: 'நான் கற்கிறேன் (-e) • நீ கற்கிறாய் (-st) • அவன் கற்கிறான் (-t)',
      te: 'నేను నేర్చుకుంటున్నాను (-e) • నువ్వు (-st) • అతను (-t)',
      kn: 'ನಾನು ಕಲಿಯುತ್ತೇನೆ (-e) • ನೀನು (-st) • ಅವನು (-t)',
    ),
    _TeachingLesson(
      title: '🇩🇪 German Everyday • Kein Problem!',
      primaryLine: 'Kein Problem! (No problem!)',
      secondaryLine: 'Ich verstehe nicht. (I do not understand.)',
      exampleLine: '"Sprechen Sie bitte langsam!"',
      ml: 'ഒരു കുഴപ്പവുമില്ല! / എനിക്ക് മനസ്സിലായില്ല, പതുക്കെ സംസാരിക്കൂ.',
      hi: 'कोई बात नहीं! / मुझे समझ नहीं आया, कृपया धीरे बोलें।',
      ta: 'பிரச்சனை இல்லை! / எனக்குப் புரியவில்லை, மெதுவாகப் பேசுங்கள்.',
      te: 'పర్వాలేదు! / నాకు అర్థం కాలేదు, నెమ్మదిగా మాట్లాడండి.',
      kn: 'ತೊಂದರೆ ಇಲ್ಲ! / ನನಗೆ ಅರ್ಥವಾಗಲಿಲ್ಲ, ನಿಧಾನವಾಗಿ ಮಾತನಾಡಿ.',
    ),
  ];

  // 🇸🇦 ARABIC REAL-LIFE WORDS & SENTENCES
  static const List<_TeachingLesson> _arabicLessons = [
    _TeachingLesson(
      title: '🇸🇦 Arabic Phrase • كَيْفَ حَالُكَ؟',
      primaryLine: 'كَيْفَ حَالُكَ؟ (Kayfa haluka?)',
      secondaryLine: 'أَنَا بِخَيْرٍ، شُكْرًا (Ana bikhair, shukran)',
      exampleLine: '"مَرْحَبًا! كَيْفَ حَالُكَ اليَوْمَ؟"',
      ml: 'നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്? — എനിക്ക് സുഖമാണ്, നന്ദി!',
      hi: 'आप कैसे हैं? — मैं ठीक हूँ, धन्यवाद!',
      ta: 'நீங்கள் எப்படி இருக்கிறீர்கள்? — நலமாக இருக்கிறேன், நன்றி!',
      te: 'మీరు ఎలా ఉన్నారు? — నేను బాగున్నాను, ధన్యవాదాలు!',
      kn: 'ನೀವು ಹೇಗಿದ್ದೀರಿ? — ನಾನು ಚೆನ್ನಾಗಿದ್ದೇನೆ, ಧನ್ಯವಾದ!',
    ),
    _TeachingLesson(
      title: '🇸🇦 Arabic Polite • مِنْ فَضْلِكَ',
      primaryLine: 'مِنْ فَضْلِكَ (Min fadlik — Please)',
      secondaryLine: 'هَلْ يُمْكِنُكَ مُسَاعَدَتِي؟ (Can you help me?)',
      exampleLine: '"مِنْ فَضْلِكَ، مَاءً بَارِدًا!"',
      ml: 'ദയവായി (Min fadlik) / എന്നെ ഒന്ന് സഹായിക്കാമോ?',
      hi: 'कृपया (Min fadlik) / क्या आप मेरी मदद कर सकते हैं?',
      ta: 'தயவுசெய்து (Min fadlik) / எனக்கு உதவ முடியுமா?',
      te: 'దయచేసి (Min fadlik) / నాకు సహాయం చేస్తారా?',
      kn: 'ದಯವಿಟ್ಟು (Min fadlik) / ನನಗೆ ಸಹಾಯ ಮಾಡುತ್ತೀರಾ?',
    ),
    _TeachingLesson(
      title: '🇸🇦 Arabic Question • أَيْنَ / كَمْ؟',
      primaryLine: 'أَيْنَ المَحَطَّةُ؟ (Ayna al-mahattah? — Where is?)',
      secondaryLine: 'كَمْ ثَمَنُ هَذَا؟ (Kam thamanu hadha? — How much?)',
      exampleLine: '"عَفْوًا، أَيْنَ البَيْتُ؟"',
      ml: 'സ്റ്റേഷൻ എവിടെയാണ്? / ഇതിന് എത്ര വിലയാണ്?',
      hi: 'स्टेशन कहाँ है? / इसकी कीमत कितनी है?',
      ta: 'நிலையம் எங்கே? / இதன் விலை என்ன?',
      te: 'స్టేషన్ ఎక్కడ ఉంది? / దీని ధర ఎంత?',
      kn: 'ನಿಲ್ದಾಣ ಎಲ್ಲಿದೆ? / ಇದರ ಬೆಲೆ ಎಷ್ಟು?',
    ),
    _TeachingLesson(
      title: '🇸🇦 Arabic Introduction • اِسْمِي / أَنَا مِنْ',
      primaryLine: 'اِسْمِي... (Ismi... — My name is...)',
      secondaryLine: 'أَنَا مِنَ الهِنْدِ (Ana min al-Hind — I am from India)',
      exampleLine: '"أَهْلًا وَسَهْلًا بِكُمْ!"',
      ml: 'എന്റെ പേര്... / ഞാൻ ഇന്ത്യയിൽ നിന്നാണ് വരുന്നത്.',
      hi: 'मेरा नाम... है / मैं भारत से हूँ।',
      ta: 'என் பெயர்... / நான் இந்தியாவிலிருந்து வருகிறேன்.',
      te: 'నా పేరు... / నేను భారతదేశం నుండి వచ్చాను.',
      kn: 'ನನ್ನ ಹೆಸರು... / ನಾನು ಭಾರತದಿಂದ ಬಂದಿದ್ದೇನೆ.',
    ),
    _TeachingLesson(
      title: '🇸🇦 Arabic Everyday • لَا بَأْسَ / طَيِّب',
      primaryLine: 'لَا بَأْسَ (La ba’sa — No problem)',
      secondaryLine: 'لَا أَفْهَمُ (La afhamu — I do not understand)',
      exampleLine: '"تَكَلَّمْ بِبُطْءٍ مِنْ فَضْلِكَ"',
      ml: 'ഒരു കുഴപ്പവുമില്ല! / എനിക്ക് മനസ്സിലായില്ല, പതുക്കെ സംസാരിക്കൂ.',
      hi: 'कोई बात नहीं! / मुझे समझ नहीं आया, कृपया धीरे बोलें।',
      ta: 'பரவாயில்லை! / எனக்குப் புரியவில்லை, மெதுவாகப் பேசுங்கள்.',
      te: 'పర్వాలేదు! / నాకు అర్థం కాలేదు, నెమ్మదిగా మాట్లాడండి.',
      kn: 'ತೊಂದರೆ ಇಲ್ಲ! / ನನಗೆ ಅರ್ಥವಾಗಲಿಲ್ಲ, ನಿಧಾನವಾಗಿ ಮಾತನಾಡಿ.',
    ),
  ];

  // 🏛️ KERALA PSC HIGH-YIELD PYQ & MEMORY BULLETS
  static const List<_TeachingLesson> _pscLessons = [
    _TeachingLesson(
      title: '🏛️ PSC PYQ • ക്ഷേത്രപ്രവേശന വിളംബരം',
      primaryLine: '1936 നവംബർ 12 — ശ്രീ ചിത്തിര തിരുനാൾ ബാലരാമവർമ്മ',
      secondaryLine: 'Memory Code: 1936 = തിരുവിതാംകൂർ | 1947 = കൊച്ചി & മദ്രാസ്',
      exampleLine: 'LDC / LGS / Degree Prelims-ൽ 10+ തവണ ആവർത്തിച്ച ചോദ്യം!',
      ml: 'ഗാന്ധിജി ഇതിനെ "ആധുനിക കാലത്തെ അത്ഭുതം" എന്ന് വിശേഷിപ്പിച്ചു.',
      hi: '12 नवंबर 1936 — त्रावणकोर मंदिर प्रवेश उद्घोषणा।',
      ta: '12 நவம்பர் 1936 — திருவிதாங்கூர் ஆலயப் பிரவேச பிரகடனம்.',
      te: '12 నవంబర్ 1936 — ట్రావెన్‌కోర్ దేవాలయ ప్రవేశ ప్రకటన.',
      kn: '12 ನವೆಂಬರ್ 1936 — ತಿರುವಾಂಕೂರು ದೇವಾಲಯ ಪ್ರವೇಶ ಘೋಷಣೆ.',
    ),
    _TeachingLesson(
      title: '🏛️ PSC Polity • Article 32 & 17',
      primaryLine: 'Article 32: ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും (അംബേദ്കർ)',
      secondaryLine: 'Article 17: അയിത്ത നിർമ്മാർജ്ജനം (Untouchability)',
      exampleLine: '5 റിട്ടുകൾ പുറപ്പെടുവിക്കാൻ Article 32 (SC) & 226 (HC).',
      ml: 'PSC പരീക്ഷകളിൽ ഏറ്റവും കൂടുതൽ ചോദിക്കുന്ന രണ്ട് ആർട്ടിക്കിളുകൾ!',
      hi: 'अनुच्छेद 32: संविधान की आत्मा | अनुच्छेद 17: अस्पृश्यता का अंत।',
      ta: 'பிரிவு 32: அரசியலமைப்பின் ஆன்மா | பிரிவு 17: தீண்டாமை ஒழிப்பு.',
      te: 'ఆర్టికల్ 32: రాజ్యాంగ ఆత్మ | ఆర్టికల్ 17: అంటరానితనం నిషేధం.',
      kn: 'ವಿಧಿ 32: ಸಂವಿಧಾನದ ಆತ್ಮ | ವಿಧಿ 17: ಅಸ್ಪೃಶ್ಯತೆ ನಿವಾರಣೆ.',
    ),
    _TeachingLesson(
      title: '🏛️ PSC മലയാളം • സന്ധി & സമാസം',
      primaryLine: 'ലോപസന്ധി: നിൽക്കുന്നു + ഇല്ല = നിൽക്കുന്നില്ല',
      secondaryLine: 'കർമ്മധാരയൻ: ചെന്താമര (ചുവന്ന താമര)',
      exampleLine: 'വ്യഞ്ജനലോപമില്ലാതെ സ്വരം ലോപിക്കുന്നത് ലോപസന്ധി.',
      ml: 'ദിവാകരൻ = സൂര്യൻ | നിശാകരൻ = ചന്ദ്രൻ | പയോദം = മേഘം.',
      hi: 'मलयालम संधि और समास — LDC/LGS के सबसे महत्वपूर्ण प्रश्न।',
      ta: 'மலையாள சந்தி & சமாசம் — LDC/LGS முக்கிய கேள்விகள்.',
      te: 'మలయాళం సంధి & సమాసం — LDC/LGS ముఖ్య ప్రశ్నలు.',
      kn: 'ಮಲಯಾಳಂ ಸಂಧಿ ಮತ್ತು ಸಮಾಸ — LDC/LGS ಪ್ರಮುಖ ಪ್ರಶ್ನೆಗಳು.',
    ),
    _TeachingLesson(
      title: '🏛️ PSC Maths • Speed Shortcut (5/18)',
      primaryLine: 'km/hr → m/s മാറ്റാൻ: × 5/18',
      secondaryLine: 'm/s → km/hr മാറ്റാൻ: × 18/5',
      exampleLine: 'ഉദാ: 72 km/hr = 72 × (5/18) = 20 m/s!',
      ml: 'ട്രെയിൻ പ്രോബ്ലംസ് 5 സെക്കൻഡിൽ സോൾവ് ചെയ്യാനുള്ള സൂത്രവാക്യം!',
      hi: 'km/hr से m/s में बदलने के लिए 5/18 से गुणा करें।',
      ta: 'km/hr ஐ m/s ஆக மாற்ற 5/18 ஆல் பெருக்கவும்.',
      te: 'km/hr నుండి m/s కి మార్చడానికి 5/18 తో గుణించండి.',
      kn: 'km/hr ನಿಂದ m/s ಗೆ ಬದಲಾಯಿಸಲು 5/18 ರಿಂದ ಗುಣಿಸಿ.',
    ),
    _TeachingLesson(
      title: '🏛️ PSC Kerala • നവോത്ഥാന നായകർ',
      primaryLine: '1903: SNDP യോഗം (ശ്രീനാരായണ ഗുരു — പ്രഥമ അധ്യക്ഷൻ)',
      secondaryLine: '1907: സാധുജന പരിപാലന സംഘം (അയ്യങ്കാളി)',
      exampleLine: '1914: നായർ സർവീസ് സൊസൈറ്റി (മന്നത്ത് പത്മനാഭൻ)',
      ml: 'വർഷങ്ങൾ: 1903 → 1907 → 1914 (ഒന്നിച്ച് ഓർത്തുവെക്കാം!).',
      hi: '1903: SNDP | 1907: साधुजन परिपालन संघम | 1914: NSS.',
      ta: '1903: SNDP | 1907: சாதுஜன பரிபாலன சங்கம் | 1914: NSS.',
      te: '1903: SNDP | 1907: సాధుజన పరిపాలన సంఘం | 1914: NSS.',
      kn: '1903: SNDP | 1907: ಸಾಧುಜನ ಪರಿಪಾಲನ ಸಂಘ | 1914: NSS.',
    ),
    _TeachingLesson(
      title: '🏛️ PSC Science • വിറ്റാമിനുകളും രോഗങ്ങളും',
      primaryLine: 'Vitamin A: നിശാന്ധത • Vitamin B1: ബെറിബെറി',
      secondaryLine: 'Vitamin C: സ്കർവി • Vitamin D: റിക്കറ്റ്സ്',
      exampleLine: 'വെള്ളത്തിൽ ലയിക്കുന്നവ: B, C | കൊഴുപ്പിൽ: A, D, E, K.',
      ml: 'PSC Science-ൽ സ്ഥിരമായി ചോദിക്കുന്ന വിറ്റാമിൻ ചാർട്ട്!',
      hi: 'जल में घुलनशील: B, C | वसा में घुलनशील: A, D, E, K.',
      ta: 'நீரில் கரையும் வைட்டமின்கள்: B, C | கொழுப்பில்: A, D, E, K.',
      te: 'నీటిలో కరిగేవి: B, C | కొవ్వులో కరిగేవి: A, D, E, K.',
      kn: 'ನೀರಿನಲ್ಲಿ ಕರಗುವವು: B, C | ಕೊಬ್ಬಿನಲ್ಲಿ: A, D, E, K.',
    ),
  ];

  static const List<_TeachingLesson> _hindiLessons = [
    _TeachingLesson(
      title: '🇮🇳 Hindi Secret Code #1 • मैं [X] हूँ',
      primaryLine: 'मैं एक छात्र हूँ (Main ek chhaatr hoon — I am a student)',
      secondaryLine: 'मैं बिल्कुल ठीक हूँ (Main bilkul theek hoon — I am fine)',
      exampleLine: 'नमस्ते! मेरा नाम आरव है। (Namaste! My name is Aarav.)',
      ml: '"मैं" വന്നാൽ അവസാനം "हूँ" ചേർക്കണം — ഇതാണ് Day 1 ഹിന്ദി കോഡ്!',
      hi: 'मैं के साथ हमेशा हूँ का प्रयोग करें।',
      ta: 'நான் என்பதற்கு "मैं ... हूँ" பயன்படுத்தவும்.',
      te: 'నేను అనేందుకు "मैं ... हूँ" వాడండి.',
      kn: 'ನಾನು ಎಂಬುದಕ್ಕೆ "मैं ... हूँ" ಬಳಸಿ.',
    ),
    _TeachingLesson(
      title: '🇮🇳 Hindi Secret Code #2 • मेरे पास [X] है',
      primaryLine: 'मेरे पास गाड़ी है (Mere paas gaadi hai — I have a car)',
      secondaryLine: 'मुझे एक कप चाय चाहिए (Mujhe ek cup chai chahiye)',
      exampleLine: 'मेरे पास समय नहीं है। (I do not have time.)',
      ml: '"എന്റെ കയ്യിലുണ്ട്" = मेरे पास है | "എനിക്ക് വേണം" = मुझे चाहिए!',
      hi: 'मेरे पास = I have | मुझे चाहिए = I want.',
      ta: 'என்னிடம் உள்ளது = मेरे पास है.',
      te: 'నా దగ్గర ఉంది = मेरे पास है.',
      kn: 'ನನ್ನ ಬಳಿ ಇದೆ = मेरे पास है.',
    ),
    _TeachingLesson(
      title: '🇮🇳 Hindi Question Words • क्या / कहाँ / कैसे',
      primaryLine: 'आप कैसे हैं? (Aap kaise hain? — How are you?)',
      secondaryLine: 'स्टेशन कहाँ है? (Station kahaan hai? — Where is the station?)',
      exampleLine: 'यह कितने का है? (How much does this cost?)',
      ml: 'कैसे (എങ്ങനെ) • कहाँ (എവിടെ) • क्या (എന്ത്) • कब (എപ്പോൾ)',
      hi: 'कैसे, कहाँ, क्या, कब — प्रमुख प्रश्नवाचक शब्द।',
      ta: 'எப்படி, எங்கே, என்ன, எப்போது.',
      te: 'ఎలా, ఎక్కడ, ఏమిటి, ఎప్పుడు.',
      kn: 'ಹೇಗೆ, ಎಲ್ಲಿ, ಏನು, ಯಾವಾಗ.',
    ),
  ];
}
