import 'pocket_language_service.dart';

/// Centralized JSON-like Map dictionary for Retention, Skip, Feedback,
/// Tomorrow's Learning Brief, and Onboarding Goal across 6 languages.
/// Keeps UI widgets free of hardcoded translations so languages switch cleanly.
class PocketRetentionLocalization {
  static String get activeLangCode {
    final raw =
        PocketLanguageService.activeLanguageNotifier.value.toLowerCase().trim();
    if (raw.startsWith('ml') || raw.contains('malayalam')) return 'ml';
    if (raw.startsWith('ta') || raw.contains('tamil')) return 'ta';
    if (raw.startsWith('hi') || raw.contains('hindi')) return 'hi';
    if (raw.startsWith('kn') || raw.contains('kannada')) return 'kn';
    if (raw.startsWith('te') || raw.contains('telugu')) return 'te';
    if (raw.startsWith('mr') || raw.contains('marathi')) return 'mr';
    if (raw.startsWith('bn') || raw.contains('bengali')) return 'bn';
    if (raw.startsWith('gu') || raw.contains('gujarati')) return 'gu';
    if (raw.startsWith('pa') || raw.contains('punjabi')) return 'pa';
    if (raw.startsWith('ar') || raw.contains('arabic')) return 'ar';
    return 'en';
  }

  static String t(String key, {Map<String, String> params = const {}}) {
    final code = activeLangCode;
    final langMap = _strings[code] ?? _strings['en']!;
    String val = langMap[key] ?? _strings['en']![key] ?? key;
    params.forEach((k, v) {
      val = val.replaceAll('{$k}', v);
    });
    return val;
  }

  static const Map<String, Map<String, String>> _strings = {
    'en': {
      'skip_btn': 'Skip',
      'skip_title': 'Skip this step?',
      'skip_subtitle': '0 points will be awarded. Tap a quick reason:',
      'skip_reason_boring': '😴 Boring / Repeated',
      'skip_reason_time': '⏱️ No time right now',
      'skip_reason_hard': '🤯 Too hard / Confusing',
      'skip_reason_know': '✅ Already know this',
      'skip_feedback_hint': 'Optional: Tell us what would make this better...',
      'skip_confirm_btn': 'Skip Step (0 pts)',
      'cancel_btn': 'Keep Playing',
      'tomorrow_brief_title': 'Next Episode: Day {nextDay} Brief',
      'tomorrow_brief_subtitle':
          'Here is what awaits you tomorrow. Keep your streak alive!',
      'tomorrow_job_hook':
          '💼 Career Track: Tomorrow you will master real-life Interview Q&A, Professional Emails, Common Mistake Fixes & Spoken Roleplay. Believe in Poket Mates — your dream job is waiting!',
      'tomorrow_exam_hook':
          '🎓 Student Exam Track: Tomorrow you will unlock high-scoring Writing formats, Grammar Mastery & Smart Vocabulary to top your exams!',
      'tomorrow_spoken_hook':
          '🗣️ Spoken Fluency Track: Tomorrow you will practice real-world dialogues, listening comprehension & confident voice delivery!',
      'feedback_ask_title': 'President asks for your Day {day} Feedback 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'Write your feedback for the President...',
      'feedback_send_btn': 'Send Feedback',
      'feedback_sent_toast': 'Feedback sent to The President! Thank you 💛',
      'proceed_next_btn': 'Proceed to Day {nextDay} Gate ➔',
      'president_day_feedback':
          '🏛️ Congrats on completing Day {day}! Feedback please — tap the red Feedback button and tell me how today felt in your own words!',
      'president_morning_job':
          '🌅 Day {nextDay} is Ready! Don’t forget today’s brief: Interview Q&A & Office English. Trust Poket Mates — you WILL succeed and land your job! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} is Ready! Today’s brief: Exam Writing & Grammar Secrets. Stay consistent and top your class! 🎓✨',
      'goal_question_title': 'What brings you to Poket Mates?',
      'goal_job_title': 'Job & Career Growth (20+)',
      'goal_exam_title': 'School / Exam Topper (<20)',
      'goal_spoken_title': 'Daily Spoken Confidence',
    },
    'ml': {
      'skip_btn': 'സ്കിപ്പ്',
      'skip_title': 'ഈ സ്റ്റെപ്പ് സ്കിപ്പ് ചെയ്യണോ?',
      'skip_subtitle': 'സ്കിപ്പ് ചെയ്താൽ പോയിന്റുകൾ ലഭിക്കില്ല (0 pts). കാരണം തിരഞ്ഞെടുക്കുക:',
      'skip_reason_boring': '😴 മടുത്തു / ഒരേപോലെ തോന്നുന്നു',
      'skip_reason_time': '⏱️ ഇപ്പോൾ സമയമില്ല',
      'skip_reason_hard': '🤯 കടുപ്പമാണ് / മനസ്സിലായില്ല',
      'skip_reason_know': '✅ എനിക്കിത് അറിയാം',
      'skip_feedback_hint': 'അഭിപ്രായം ഉണ്ടെങ്കിൽ ഇവിടെ എഴുതാം (Optional)...',
      'skip_confirm_btn': 'സ്കിപ്പ് ചെയ്യുക (0 pts)',
      'cancel_btn': 'തുടരുക',
      'tomorrow_brief_title': 'അടുത്ത എപ്പിസോഡ്: Day {nextDay} ബ്രീഫ്',
      'tomorrow_brief_subtitle':
          'നാളെ നിങ്ങൾ പഠിക്കാൻ പോകുന്ന കാര്യങ്ങൾ താഴെ കാണാം. മറക്കാതെ തിരികെ വരൂ!',
      'tomorrow_job_hook':
          '💼 ജോബ് ട്രാക്ക്: നാളെ HR ഇന്റർവ്യൂ ചോദ്യങ്ങൾ, പ്രൊഫഷണൽ Email, മലയാളികൾ വരുത്തുന്ന തെറ്റുകൾ തിരുത്തൽ, ഓഫീസ് സംസാരം എന്നിവയാണ്. Poket Mates-നെ വിശ്വസിക്കൂ — നിങ്ങൾക്ക് ജോലി കിട്ടും, ഉറപ്പ്!',
      'tomorrow_exam_hook':
          '🎓 സ്റ്റുഡന്റ് എക്സാം ട്രാക്ക്: നാളെ പരീക്ഷയിൽ ഫുൾ മാർക്ക് വാങ്ങാനുള്ള Writing, Grammar, Smart Vocabulary എന്നിവ പഠിക്കാം!',
      'tomorrow_spoken_hook':
          '🗣️ സ്പോക്കൺ ട്രാക്ക്: നാളെ റിയൽ-ലൈഫ് സംഭാഷണങ്ങൾ, Audio Listening, വോയിസ് പ്രാക്ടീസ് എന്നിവയാണ്!',
      'feedback_ask_title': 'Day {day} എങ്ങനെയുണ്ടായിരുന്നു? പ്രസിഡന്റിന് ഫീഡ്ബാക്ക് തരുമോ? 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'നിങ്ങളുടെ അഭിപ്രായം ഇവിടെ എഴുതൂ...',
      'feedback_send_btn': 'ഫീഡ്ബാക്ക് അയക്കുക',
      'feedback_sent_toast': 'പ്രസിഡന്റിന് ഫീഡ്ബാക്ക് അയച്ചു! നന്ദി 💛',
      'proceed_next_btn': 'Day {nextDay} ഗേറ്റിലേക്ക് പോകാം ➔',
      'president_day_feedback':
          '🏛️ Day {day} വിജയകരമായി പൂർത്തിയാക്കി! ഫീഡ്ബാക്ക് തരുമോ? ചുവപ്പ് Feedback ബട്ടണിൽ അമർത്തി നിങ്ങളുടെ അഭിപ്രായം പറയൂ!',
      'president_morning_job':
          '🌅 Day {nextDay} തുറന്നു! നാളത്തെ പഠനം മറക്കല്ലേ: Interview Q&A & Office English. Poket Mates-നെ വിശ്വസിക്കൂ, നിങ്ങൾ തീർച്ചയായും ജോലി നേടി രക്ഷപ്പെടും! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} തുറന്നു! ഇന്നത്തെ പഠനം മറക്കല്ലേ: എക്സാം റൈറ്റിംഗ് & ഗ്രാമർ. സ്ഥിരമായി പഠിച്ച് ടോപ്പർ ആകൂ! 🎓✨',
      'goal_question_title': 'നിങ്ങൾ എന്ത് ലക്ഷ്യത്തോടെയാണ് വരുന്നത്?',
      'goal_job_title': 'ജോലി & കരിയർ (20+ Job Seeker)',
      'goal_exam_title': 'പഠനം & എക്സാം (<20 Student)',
      'goal_spoken_title': 'ദൈനംദിന സംസാരം (Spoken)',
    },
    'ta': {
      'skip_btn': 'தவிர்',
      'skip_title': 'இந்தப் படியைத் தவிர்க்கவா?',
      'skip_subtitle': 'புள்ளிகள் கிடைக்காது (0 pts). காரணத்தைத் தேர்ந்தெடுக்கவும்:',
      'skip_reason_boring': '😴 சலிப்பாக உள்ளது',
      'skip_reason_time': '⏱️ இப்போது நேரமில்லை',
      'skip_reason_hard': '🤯 கடினமாக உள்ளது',
      'skip_reason_know': '✅ எனக்கு இது தெரியும்',
      'skip_feedback_hint': 'உங்கள் கருத்தை இங்கே எழுதலாம் (விரும்பினால்)...',
      'skip_confirm_btn': 'தவிர் (0 pts)',
      'cancel_btn': 'தொடர்க',
      'tomorrow_brief_title': 'அடுத்த பகுதி: Day {nextDay} சுருக்கம்',
      'tomorrow_brief_subtitle': 'நாளை நீங்கள் கற்கப் போவது இதோ:',
      'tomorrow_job_hook':
          '💼 வேலை வாய்ப்பு: நாளை Interview Q&A, Professional Email & Office English. Poket Mates-ஐ நம்புங்கள் — நிச்சயம் வேலை கிடைக்கும்!',
      'tomorrow_exam_hook':
          '🎓 மாணவர் தேர்வு: நாளை தேர்வில் அதிக மதிப்பெண் பெற Writing & Grammar பயிற்சி!',
      'tomorrow_spoken_hook':
          '🗣️ பேச்சுப் பயிற்சி: நாளை நிஜ வாழ்க்கை உரையாடல்கள் மற்றும் Audio பயிற்சி!',
      'feedback_ask_title': 'Day {day} கருத்து தெரிவிக்கிறீர்களா? 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'உங்கள் கருத்தை எழுதுங்கள்...',
      'feedback_send_btn': 'கருத்து அனுப்பு',
      'feedback_sent_toast': 'உங்கள் கருத்து அனுப்பப்பட்டது! நன்றி 💛',
      'proceed_next_btn': 'Day {nextDay} நுழைவாயிலுக்குச் செல் ➔',
      'president_day_feedback':
          '🏛️ Day {day} முடித்ததற்கு வாழ்த்துகள்! சிவப்பு Feedback பொத்தானை அழுத்தி உங்கள் கருத்தைக் கூறுங்கள்!',
      'president_morning_job':
          '🌅 Day {nextDay} தயார்! இன்றைய Interview & Office English பயிற்சியை மறக்காதீர்கள். நிச்சயம் வெற்றி பெறுவீர்கள்! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} தயார்! இன்றைய தேர்வு மற்றும் இலக்கணப் பயிற்சியைத் தொடங்குங்கள்! 🎓✨',
      'goal_question_title': 'உங்கள் முக்கிய நோக்கம் என்ன?',
      'goal_job_title': 'வேலை & தொழில் (20+ Job)',
      'goal_exam_title': 'பள்ளி & தேர்வு (<20 Student)',
      'goal_spoken_title': 'தினசரி ஆங்கிலப் பேச்சு',
    },
    'hi': {
      'skip_btn': 'स्किप',
      'skip_title': 'यह स्टेप स्किप करें?',
      'skip_subtitle': 'कोई पॉइंट नहीं मिलेगा (0 pts). कारण चुनें:',
      'skip_reason_boring': '😴 बोरिंग / दोहराव लग रहा है',
      'skip_reason_time': '⏱️ अभी समय नहीं है',
      'skip_reason_hard': '🤯 कठिन लग रहा है',
      'skip_reason_know': '✅ मुझे यह पहले से आता है',
      'skip_feedback_hint': 'सुझाव लिखें (वैकल्पिक)...',
      'skip_confirm_btn': 'स्किप करें (0 pts)',
      'cancel_btn': 'जारी रखें',
      'tomorrow_brief_title': 'अगला एपिसोड: Day {nextDay} ब्रीफ',
      'tomorrow_brief_subtitle': 'कल आप क्या सीखेंगे, यहाँ देखें:',
      'tomorrow_job_hook':
          '💼 जॉब ट्रैक: कल Interview Q&A, Professional Email और Office English! Poket Mates पर भरोसा रखें — आपको नौकरी ज़रूर मिलेगी!',
      'tomorrow_exam_hook':
          '🎓 स्टूडेंट ट्रैक: कल परीक्षा में टॉप करने के लिए Writing और Grammar सीखें!',
      'tomorrow_spoken_hook':
          '🗣️ स्पोकन ट्रैक: कल रियल-लाइफ बातचीत और ऑडियो प्रैक्टिस!',
      'feedback_ask_title': 'Day {day} पर अपना फीडबैक दें 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'यहाँ अपना फीडबैक लिखें...',
      'feedback_send_btn': 'फीडबैक भेजें',
      'feedback_sent_toast': 'आपका फीडबैक भेज दिया गया! धन्यवाद 💛',
      'proceed_next_btn': 'Day {nextDay} गेट पर जाएं ➔',
      'president_day_feedback':
          '🏛️ Day {day} पूरा करने की बधाई! लाल Feedback बटन दबाकर अपना अनुभव बताएं!',
      'president_morning_job':
          '🌅 Day {nextDay} तैयार है! आज की Interview & Office प्रैक्टिस न भूलें। आप ज़रूर सफल होंगे! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} तैयार है! आज की परीक्षा और ग्रामर प्रैक्टिस शुरू करें! 🎓✨',
      'goal_question_title': 'आप किस लक्ष्य के लिए सीख रहे हैं?',
      'goal_job_title': 'नौकरी और करियर (20+ Job)',
      'goal_exam_title': 'स्कूल / परीक्षा (<20 Student)',
      'goal_spoken_title': 'दैनिक बोलचाल (Spoken)',
    },
    'kn': {
      'skip_btn': 'ಸ್ಕಿಪ್',
      'skip_title': 'ಈ ಹಂತವನ್ನು ಸ್ಕಿಪ್ ಮಾಡಬೇಕೇ?',
      'skip_subtitle': 'ಯಾವುದೇ ಅಂಕಗಳು ಸಿಗುವುದಿಲ್ಲ (0 pts). ಕಾರಣ ಆಯ್ಕೆಮಾಡಿ:',
      'skip_reason_boring': '😴 ಬೇಸರ / ಪುನರಾವರ್ತನೆ',
      'skip_reason_time': '⏱️ ಈಗ ಸಮಯವಿಲ್ಲ',
      'skip_reason_hard': '🤯 ಕಷ್ಟವಾಗಿದೆ',
      'skip_reason_know': '✅ ನನಗೆ ಇದು ತಿಳಿದಿದೆ',
      'skip_feedback_hint': 'ನಿಮ್ಮ ಸಲಹೆ ಬರೆಯಿರಿ (ಐಚ್ಛಿಕ)...',
      'skip_confirm_btn': 'ಸ್ಕಿಪ್ ಮಾಡಿ (0 pts)',
      'cancel_btn': 'ಮುಂದುವರಿಸಿ',
      'tomorrow_brief_title': 'ಮುಂದಿನ ಸಂಚಿಕೆ: Day {nextDay} ಮಾಹಿತಿ',
      'tomorrow_brief_subtitle': 'ನಾಳೆ ನೀವು ಕಲಿಯುವ ವಿಷಯಗಳು ಇಲ್ಲಿವೆ:',
      'tomorrow_job_hook':
          '💼 ಉದ್ಯೋಗ ಟ್ರ್ಯಾಕ್: ನಾಳೆ Interview Q&A, Professional Email ಮತ್ತು Office English. Poket Mates ನಂಬಿ — ನಿಮಗೆ ಖಂಡಿತ ಉದ್ಯೋಗ ಸಿಗುತ್ತದೆ!',
      'tomorrow_exam_hook':
          '🎓 ವಿದ್ಯಾರ್ಥಿ ಟ್ರ್ಯಾಕ್: ನಾಳೆ ಪರೀಕ್ಷೆಯಲ್ಲಿ ಉತ್ತಮ ಅಂಕ ಪಡೆಯಲು Writing ಮತ್ತು Grammar!',
      'tomorrow_spoken_hook':
          '🗣️ ಸ್ಪೋಕನ್ ಟ್ರ್ಯಾಕ್: ನಾಳೆ ನೈಜ ಸಂಭಾಷಣೆ ಮತ್ತು ಆಡಿಯೋ ಅಭ್ಯಾಸ!',
      'feedback_ask_title': 'Day {day} ಬಗ್ಗೆ ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆ ನೀಡಿ 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆ ಇಲ್ಲಿ ಬರೆಯಿರಿ...',
      'feedback_send_btn': 'ಪ್ರತಿಕ್ರಿಯೆ ಕಳುಹಿಸಿ',
      'feedback_sent_toast': 'ಪ್ರತಿಕ್ರಿಯೆ ಕಳುಹಿಸಲಾಗಿದೆ! ಧನ್ಯವಾದಗಳು 💛',
      'proceed_next_btn': 'Day {nextDay} ಗೇಟ್‌ಗೆ ಹೋಗಿ ➔',
      'president_day_feedback':
          '🏛️ Day {day} ಪೂರ್ಣಗೊಳಿಸಿದ್ದಕ್ಕೆ ಅಭಿನಂದನೆಗಳು! ಕೆಂಪು Feedback ಬಟನ್ ಒತ್ತಿ ನಿಮ್ಮ ಅನಿಸಿಕೆ ತಿಳಿಸಿ!',
      'president_morning_job':
          '🌅 Day {nextDay} ಸಿದ್ಧವಾಗಿದೆ! ಇಂದಿನ Interview & Office English ಅಭ್ಯಾಸ ಮರೆಯಬೇಡಿ! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} ಸಿದ್ಧವಾಗಿದೆ! ಇಂದಿನ ಪರೀಕ್ಷಾ ಮತ್ತು ವ್ಯಾಕರಣ ಅಭ್ಯಾಸ ಪ್ರಾರಂಭಿಸಿ! 🎓✨',
      'goal_question_title': 'ನಿಮ್ಮ ಮುಖ್ಯ ಗುರಿ ಏನು?',
      'goal_job_title': 'ಉದ್ಯೋಗ ಮತ್ತು ವೃತ್ತಿ (20+ Job)',
      'goal_exam_title': 'ಶಾಲೆ ಮತ್ತು ಪರೀಕ್ಷೆ (<20 Student)',
      'goal_spoken_title': 'ದೈನಂದಿನ ಮಾತುಕತೆ (Spoken)',
    },
    'te': {
      'skip_btn': 'స్కిప్',
      'skip_title': 'ఈ స్టెప్ స్కిప్ చేయాలా?',
      'skip_subtitle': 'పాయింట్లు రావు (0 pts). కారణం ఎంచుకోండి:',
      'skip_reason_boring': '😴 బోర్ కొడుతోంది / రిపీట్ అవుతోంది',
      'skip_reason_time': '⏱️ ఇప్పుడు సమయం లేదు',
      'skip_reason_hard': '🤯 కష్టంగా ఉంది',
      'skip_reason_know': '✅ నాకు ఇది ముందే తెలుసు',
      'skip_feedback_hint': 'మీ అభిప్రాయం రాయండి (ఐచ్ఛికం)...',
      'skip_confirm_btn': 'స్కిప్ చేయి (0 pts)',
      'cancel_btn': 'కొనసాగించు',
      'tomorrow_brief_title': 'తరువాతి ఎపిసోడ్: Day {nextDay} బ్రీఫ్',
      'tomorrow_brief_subtitle': 'రేపు మీరు నేర్చుకోబోయే విషయాలు:',
      'tomorrow_job_hook':
          '💼 జాబ్ ట్రాక్: రేపు Interview Q&A, Professional Email & Office English. Poket Mates ని నమ్మండి — మీకు ఖచ్చితంగా జాబ్ వస్తుంది!',
      'tomorrow_exam_hook':
          '🎓 స్టూడెంట్ ట్రాక్: రేపు పరీక్షల్లో టాపర్ కావడానికి Writing & Grammar!',
      'tomorrow_spoken_hook':
          '🗣️ స్పోకెన్ ట్రాక్: రేపు రియల్-లైఫ్ సంభాషణలు & ఆడియో ప్రాక్టీస్!',
      'feedback_ask_title': 'Day {day} పై మీ ఫీడ్‌బ్యాక్ ఇవ్వండి 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'మీ ఫీడ్‌బ్యాక్ ఇక్కడ రాయండి...',
      'feedback_send_btn': 'ఫీడ్‌బ్యాక్ పంపు',
      'feedback_sent_toast': 'మీ ఫీడ్‌బ్యాక్ పంపబడింది! ధన్యవాదాలు 💛',
      'proceed_next_btn': 'Day {nextDay} గేట్‌కు వెళ్ళండి ➔',
      'president_day_feedback':
          '🏛️ Day {day} పూర్తి చేసినందుకు అభినందనలు! ఎరుపు Feedback బటన్ నొక్కి మీ అభిప్రాయం చెప్పండి!',
      'president_morning_job':
          '🌅 Day {nextDay} సిద్ధంగా ఉంది! ఈరోజు Interview & Office English మర్చిపోకండి! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} సిద్ధంగా ఉంది! ఈరోజు ఎగ్జామ్ & గ్రామర్ ప్రాక్టీస్ మొదలుపెట్టండి! 🎓✨',
      'goal_question_title': 'మీరు ఏ లక్ష్యంతో వస్తున్నారు?',
      'goal_job_title': 'ఉద్యోగం & కెరీర్ (20+ Job)',
      'goal_exam_title': 'స్కూల్ / పరీక్షలు (<20 Student)',
      'goal_spoken_title': 'రోజువారీ ఇంగ్లీష్ మాట్లాడటం',
    },
    'mr': {
      'skip_btn': 'Skip',
      'skip_title': 'ही पायरी वगळायची का?',
      'skip_subtitle': 'कोणतेही गुण मिळणार नाहीत (0 pts). कारण निवडा:',
      'skip_reason_boring': '😴 कंटाळवाणे / पुन्हा तेच वाटते',
      'skip_reason_time': '⏱️ सध्या वेळ नाही',
      'skip_reason_hard': '🤯 कठीण वाटते',
      'skip_reason_know': '✅ मला हे आधीच येते',
      'skip_feedback_hint': 'तुमचा अभिप्राय लिहा (ऐच्छिक)...',
      'skip_confirm_btn': 'वगळा (0 pts)',
      'cancel_btn': 'सुरू ठेवा',
      'tomorrow_brief_title': 'पुढील भाग: Day {nextDay} माहिती',
      'tomorrow_brief_subtitle': 'उद्या तुम्ही काय शिकणार आहात ते पहा:',
      'tomorrow_job_hook':
          '💼 जॉब ट्रॅक: उद्या Interview Q&A, Professional Email आणि Office English. Poket Mates वर विश्वास ठेवा — तुम्हाला नोकरी नक्की मिळेल!',
      'tomorrow_exam_hook':
          '🎓 विद्यार्थी ट्रॅक: उद्या परीक्षेत अव्वल येण्यासाठी Writing आणि Grammar!',
      'tomorrow_spoken_hook':
          '🗣️ स्पोकन ट्रॅक: उद्या रिअल-लाइफ संवाद आणि ऑडिओ सराव!',
      'feedback_ask_title': 'Day {day} बद्दल तुमचा अभिप्राय द्या 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'तुमचा अभिप्राय येथे लिहा...',
      'feedback_send_btn': 'अभिप्राय पाठवा',
      'feedback_sent_toast': 'अभिप्राय पाठवला! धन्यवाद 💛',
      'proceed_next_btn': 'Day {nextDay} गेटवर जा ➔',
      'president_day_feedback':
          '🏛️ Day {day} पूर्ण केल्याबद्दल अभिनंदन! लाल Feedback बटण दाबून तुमचा अनुभव सांगा!',
      'president_morning_job':
          '🌅 Day {nextDay} तयार आहे! आजचा Interview & Office सराव विसरू नका! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} तयार आहे! आजचा परीक्षा आणि व्याकरण सराव सुरू करा! 🎓✨',
      'goal_question_title': 'तुमचे मुख्य ध्येय काय आहे?',
      'goal_job_title': 'नोकरी आणि करिअर (20+ Job)',
      'goal_exam_title': 'शाळा / परीक्षा (<20 Student)',
      'goal_spoken_title': 'दररोजचे इंग्रजी बोलणे',
    },
    'bn': {
      'skip_btn': 'Skip',
      'skip_title': 'এই ধাপটি স্কিপ করবেন?',
      'skip_subtitle': 'কোনো পয়েন্ট পাবেন না (0 pts). কারণ বেছে নিন:',
      'skip_reason_boring': '😴 একঘেয়ে লাগছে',
      'skip_reason_time': '⏱️ এখন সময় নেই',
      'skip_reason_hard': '🤯 কঠিন লাগছে',
      'skip_reason_know': '✅ আমি এটা আগে থেকেই জানি',
      'skip_feedback_hint': 'আপনার মতামত লিখুন (ঐচ্ছিক)...',
      'skip_confirm_btn': 'স্কিপ করুন (0 pts)',
      'cancel_btn': 'চালিয়ে যান',
      'tomorrow_brief_title': 'পরবর্তী পর্ব: Day {nextDay} ব্রিফ',
      'tomorrow_brief_subtitle': 'আগামীকাল আপনি যা শিখবেন:',
      'tomorrow_job_hook':
          '💼 জব ট্র্যাক: কাল Interview Q&A, Professional Email এবং Office English. Poket Mates-এ বিশ্বাস রাখুন — আপনি অবশ্যই চাকরি পাবেন!',
      'tomorrow_exam_hook':
          '🎓 স্টুডেন্ট ট্র্যাক: কাল পরীক্ষায় ভালো ফলের জন্য Writing ও Grammar!',
      'tomorrow_spoken_hook':
          '🗣️ স্পোকেন ট্র্যাক: কাল রিয়েল-লাইফ কথোপকথন ও অডিও প্র্যাকটিস!',
      'feedback_ask_title': 'Day {day} সম্পর্কে আপনার মতামত দিন 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'এখানে আপনার মতামত লিখুন...',
      'feedback_send_btn': 'মতামত পাঠান',
      'feedback_sent_toast': 'মতামত পাঠানো হয়েছে! ধন্যবাদ 💛',
      'proceed_next_btn': 'Day {nextDay} গেটে যান ➔',
      'president_day_feedback':
          '🏛️ Day {day} সম্পূর্ণ করার জন্য অভিনন্দন! লাল Feedback বোতামে ট্যাপ করে আপনার মতামত জানান!',
      'president_morning_job':
          '🌅 Day {nextDay} প্রস্তুত! আজকের Interview ও Office প্র্যাকটিস ভুলবেন না! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} প্রস্তুত! আজকের পরীক্ষা ও গ্রামার প্র্যাকটিস শুরু করুন! 🎓✨',
      'goal_question_title': 'আপনার মূল লক্ষ্য কী?',
      'goal_job_title': 'চাকরি ও ক্যারিয়ার (20+ Job)',
      'goal_exam_title': 'স্কুল / পরীক্ষা (<20 Student)',
      'goal_spoken_title': 'দৈনন্দিন ইংরেজি বলা',
    },
    'gu': {
      'skip_btn': 'Skip',
      'skip_title': 'આ સ્ટેપ સ્કિપ કરવું છે?',
      'skip_subtitle': 'કોઈ પોઈન્ટ મળશે નહીં (0 pts). કારણ પસંદ કરો:',
      'skip_reason_boring': '😴 કંટાળાજનક લાગે છે',
      'skip_reason_time': '⏱️ અત્યારે સમય નથી',
      'skip_reason_hard': '🤯 અઘરું લાગે છે',
      'skip_reason_know': '✅ મને આ પહેલેથી આવડે છે',
      'skip_feedback_hint': 'તમારો અભિપ્રાય લખો (વૈકલ્પિક)...',
      'skip_confirm_btn': 'સ્કિપ કરો (0 pts)',
      'cancel_btn': 'ચાલુ રાખો',
      'tomorrow_brief_title': 'આગળનો ભાગ: Day {nextDay} માહિતી',
      'tomorrow_brief_subtitle': 'આવતીકાલે તમે શું શીખશો:',
      'tomorrow_job_hook':
          '💼 જોબ ટ્રેક: કાલે Interview Q&A, Professional Email અને Office English. Poket Mates પર વિશ્વાસ રાખો — તમને નોકરી જરૂર મળશે!',
      'tomorrow_exam_hook':
          '🎓 સ્ટુડન્ટ ટ્રેક: કાલે પરીક્ષામાં ટોપ કરવા Writing અને Grammar!',
      'tomorrow_spoken_hook':
          '🗣️ સ્પોકન ટ્રેક: કાલે રિયલ-લાઇફ વાતચીત અને ઓડિયો પ્રેક્ટિસ!',
      'feedback_ask_title': 'Day {day} વિશે તમારો અભિપ્રાય આપો 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'તમારો અભિપ્રાય અહીં લખો...',
      'feedback_send_btn': 'અભિપ્રાય મોકલો',
      'feedback_sent_toast': 'અભિપ્રાય મોકલાયો! આભાર 💛',
      'proceed_next_btn': 'Day {nextDay} ગેટ પર જાઓ ➔',
      'president_day_feedback':
          '🏛️ Day {day} પૂર્ણ કરવા બદલ અભિનંદન! લાલ Feedback બટન દબાવીને તમારો અનુભવ જણાવો!',
      'president_morning_job':
          '🌅 Day {nextDay} તૈયાર છે! આજની Interview અને Office પ્રેક્ટિસ ભૂલશો નહીં! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} તૈયાર છે! આજની પરીક્ષા અને ગ્રામર પ્રેક્ટિસ શરૂ કરો! 🎓✨',
      'goal_question_title': 'તમારો મુખ્ય હેતુ શું છે?',
      'goal_job_title': 'નોકરી અને કરિયર (20+ Job)',
      'goal_exam_title': 'શાળા / પરીક્ષા (<20 Student)',
      'goal_spoken_title': 'રોજિંદી અંગ્રેજી બોલચાલ',
    },
    'pa': {
      'skip_btn': 'Skip',
      'skip_title': 'ਇਹ ਸਟੈੱਪ ਛੱਡਣਾ ਹੈ?',
      'skip_subtitle': 'ਕੋਈ ਪੁਆਇੰਟ ਨਹੀਂ ਮਿਲੇਗਾ (0 pts). ਕਾਰਨ ਚੁਣੋ:',
      'skip_reason_boring': '😴 ਬੋਰਿੰਗ ਲੱਗ ਰਿਹਾ ਹੈ',
      'skip_reason_time': '⏱️ ਹੁਣ ਸਮਾਂ ਨਹੀਂ ਹੈ',
      'skip_reason_hard': '🤯 ਔਖਾ ਲੱਗ ਰਿਹਾ ਹੈ',
      'skip_reason_know': '✅ ਮੈਨੂੰ ਇਹ ਪਹਿਲਾਂ ਹੀ ਆਉਂਦਾ ਹੈ',
      'skip_feedback_hint': 'ਆਪਣੀ ਰਾਏ ਲਿਖੋ (ਵਿਕਲਪਿਕ)...',
      'skip_confirm_btn': 'ਛੱਡੋ (0 pts)',
      'cancel_btn': 'ਜਾਰੀ ਰੱਖੋ',
      'tomorrow_brief_title': 'ਅਗਲਾ ਐਪੀਸੋਡ: Day {nextDay} ਬ੍ਰੀਫ਼',
      'tomorrow_brief_subtitle': 'ਕੱਲ੍ਹ ਤੁਸੀਂ ਕੀ ਸਿੱਖੋਗੇ:',
      'tomorrow_job_hook':
          '💼 ਜੌਬ ਟਰੈਕ: ਕੱਲ੍ਹ Interview Q&A, Professional Email ਅਤੇ Office English. Poket Mates ਤੇ ਭਰੋਸਾ ਰੱਖੋ — ਤੁਹਾਨੂੰ ਨੌਕਰੀ ਜ਼ਰੂਰ ਮਿਲੇਗੀ!',
      'tomorrow_exam_hook':
          '🎓 ਵਿਦਿਆਰਥੀ ਟਰੈਕ: ਕੱਲ੍ਹ ਇਮਤਿਹਾਨ ਵਿੱਚ ਟਾਪ ਕਰਨ ਲਈ Writing ਤੇ Grammar!',
      'tomorrow_spoken_hook':
          '🗣️ ਸਪੋਕਨ ਟਰੈਕ: ਕੱਲ੍ਹ ਅਸਲ-ਜ਼ਿੰਦਗੀ ਗੱਲਬਾਤ ਤੇ ਆਡੀਓ ਅਭਿਆਸ!',
      'feedback_ask_title': 'Day {day} ਬਾਰੇ ਆਪਣੀ ਰਾਏ ਦਿਓ 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'ਆਪਣੀ ਰਾਏ ਇੱਥੇ ਲਿਖੋ...',
      'feedback_send_btn': 'ਰਾਏ ਭੇਜੋ',
      'feedback_sent_toast': 'ਰਾਏ ਭੇਜੀ ਗਈ! ਧੰਨਵਾਦ 💛',
      'proceed_next_btn': 'Day {nextDay} ਗੇਟ ਤੇ ਜਾਓ ➔',
      'president_day_feedback':
          '🏛️ Day {day} ਪੂਰਾ ਕਰਨ ਤੇ ਵਧਾਈਆਂ! ਲਾਲ Feedback ਬਟਨ ਦਬਾ ਕੇ ਆਪਣਾ ਤਜਰਬਾ ਦੱਸੋ!',
      'president_morning_job':
          '🌅 Day {nextDay} ਤਿਆਰ ਹੈ! ਅੱਜ ਦਾ Interview ਤੇ Office ਅਭਿਆਸ ਨਾ ਭੁੱਲੋ! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} ਤਿਆਰ ਹੈ! ਅੱਜ ਦਾ ਇਮਤਿਹਾਨ ਤੇ ਗ੍ਰਾਮਰ ਅਭਿਆਸ ਸ਼ੁਰੂ ਕਰੋ! 🎓✨',
      'goal_question_title': 'ਤੁਹਾਡਾ ਮੁੱਖ ਟੀਚਾ ਕੀ ਹੈ?',
      'goal_job_title': 'ਨੌਕਰੀ ਤੇ ਕਰੀਅਰ (20+ Job)',
      'goal_exam_title': 'ਸਕੂਲ / ਇਮਤਿਹਾਨ (<20 Student)',
      'goal_spoken_title': 'ਰੋਜ਼ਾਨਾ ਅੰਗਰੇਜ਼ੀ ਬੋਲਣਾ',
    },
    'ar': {
      'skip_btn': 'Skip',
      'skip_title': 'هل تريد تخطي هذه الخطوة؟',
      'skip_subtitle': 'لن تحصل على نقاط (0 pts). اختر السبب:',
      'skip_reason_boring': '😴 ممل / مكرر',
      'skip_reason_time': '⏱️ لا يوجد وقت الآن',
      'skip_reason_hard': '🤯 صعب / غير واضح',
      'skip_reason_know': '✅ أعرف هذا بالفعل',
      'skip_feedback_hint': 'اكتب ملاحظاتك (اختياري)...',
      'skip_confirm_btn': 'تخطي (0 pts)',
      'cancel_btn': 'متابعة',
      'tomorrow_brief_title': 'الحلقة القادمة: ملخص Day {nextDay}',
      'tomorrow_brief_subtitle': 'إليك ما ينتظرك غداً:',
      'tomorrow_job_hook':
          '💼 مسار الوظيفة: غداً أسئلة المقابلات والبريد المهني وإنجليزية العمل. ثق بـ Poket Mates — ستحصل على وظيفتك بإذن الله!',
      'tomorrow_exam_hook':
          '🎓 مسار الطلاب: غداً أسرار الكتابة والقواعد للتفوق في الامتحانات!',
      'tomorrow_spoken_hook':
          '🗣️ مسار المحادثة: غداً حوارات واقعية وتدريب صوتي!',
      'feedback_ask_title': 'شاركنا رأيك في Day {day} 🏛️',
      'feedback_red_btn': 'Feedback',
      'feedback_box_hint': 'اكتب رأيك للرئيس هنا...',
      'feedback_send_btn': 'إرسال الرأي',
      'feedback_sent_toast': 'تم إرسال رأيك! شكراً لك 💛',
      'proceed_next_btn': 'الانتقال إلى بوابة Day {nextDay} ➔',
      'president_day_feedback':
          '🏛️ تهانينا على إتمام Day {day}! اضغط على زر Feedback الأحمر وأخبرني برأيك!',
      'president_morning_job':
          '🌅 Day {nextDay} جاهز! لا تنسَ تدريب المقابلات وإنجليزية العمل اليوم! 💼🔥',
      'president_morning_exam':
          '🌅 Day {nextDay} جاهز! ابدأ تدريب الامتحانات والقواعد اليوم! 🎓✨',
      'goal_question_title': 'ما هو هدفك الرئيسي؟',
      'goal_job_title': 'الوظيفة والعمل (20+ Job)',
      'goal_exam_title': 'المدرسة والامتحانات (<20 Student)',
      'goal_spoken_title': 'التحدث بثقة يومياً',
    },
  };
}
