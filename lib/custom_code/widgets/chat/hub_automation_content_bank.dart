/// Deep 30-day engagement & Q&A content bank for Community Hubs
/// (English, Arabic, German, Hindi, Kerala PSC).
/// Used by both Admin Hub Automation (30-min cadence + doubt check-ins)
/// and Robot-to-Robot Q&A dialogues.
class HubAutomationContentBank {
  static List<String> getAdminLessons(String track) {
    switch (track) {
      case 'Arabic':
        return _arabicLessons;
      case 'German':
        return _germanLessons;
      case 'Hindi':
        return _hindiLessons;
      case 'Kerala PSC':
        return _pscLessons;
      default:
        return _englishLessons;
    }
  }

  static List<List<String>> getRobotDialoguePairs(String track) {
    switch (track) {
      case 'Arabic':
        return _arabicRobotPairs;
      case 'German':
        return _germanRobotPairs;
      case 'Hindi':
        return _hindiRobotPairs;
      case 'Kerala PSC':
        return _pscRobotPairs;
      default:
        return _englishRobotPairs;
    }
  }

  static const List<String> _englishLessons = [
    '📘 Daily English Pattern:\n"I am looking forward to + [Verb-ing]"\nExample: "I am looking forward to meeting you!" (നിങ്ങളെ കാണാൻ ഞാൻ ആഗ്രഹിക്കുന്നു)\n👇 Try making 1 sentence with it! Any doubts? Ask here!',
    '💬 Smart Everyday Phrase:\nInstead of "I am very busy", say:\n✨ "My schedule is packed today."\n✨ "I have a lot on my plate."\n(എനിക്ക് ഇന്ന് തിരക്കാണ്)\n👇 Which one will you use today?',
    '📘 Grammar Fix:\n❌ "I didn\'t went there."\n✅ "I didn\'t go there."\nRule: After did / didn\'t, always use the base verb (V1).\n👇 Write one "I didn\'t..." sentence below!',
    '🎙️ Quick Self-Introduction Check:\nNew members! Introduce yourself in 2 lines: Your name, city, and why you want to speak English confidently! 💬',
    '💬 Polite Request Phrase:\n"Would you mind + [Verb-ing]?" (നിങ്ങൾക്ക് വിരോധമുണ്ടോ?)\nExample: "Would you mind opening the window?"\n👇 Try writing one polite request!',
    '📘 Preposition Check:\n✅ "Good AT English" (Not "good in")\n✅ "Interested IN learning" (Not "interested on")\n👇 Make 1 sentence using "good at"!',
    '💬 Natural Conversation Opener:\n"How has your day been so far?" (ഇതുവരെ ഇന്നത്തെ ദിവസം എങ്ങനെയുണ്ടായിരുന്നു?)\n👇 Reply with 1 sentence about your day today!',
    '📘 Tenses Made Easy:\n"I have been learning English for 2 weeks." (ഞാൻ 2 ആഴ്ചയായി ഇംഗ്ലീഷ് പഠിച്ചുകൊണ്ടിരിക്കുകയാണ്)\n👇 How long have you been practicing?',
    '❓ Doubt Clearing Corner:\nDo you have any doubts in English grammar, pronunciation, or today\'s lessons? Drop your question here — let\'s solve it together! 🤝',
    '💬 Confidence Phrase:\n"Could you please speak a little slower?" (ദയവായി അല്പം പതുക്കെ സംസാരിക്കാമോ?)\nSuper useful when talking to strangers or in interviews!',
    '📘 Common Mistake Fix:\n❌ "I am having two brothers."\n✅ "I have two brothers."\n("Have" for family/possession is not used in "-ing" form!)',
    '💬 Workplace / Interview Phrase:\n"I\'d be happy to help with that." (അതിൽ സഹായിക്കാൻ എനിക്ക് സന്തോഷമേയുള്ളൂ.)\n👇 Practice typing this phrase once!',
    '📘 Modal Verb Tip:\nUse "Should" for advice (ചെയ്യണം), "Must" for strong rule (നിർബന്ധമായും ചെയ്യണം).\nExample: "We should practice 10 minutes daily."',
    '💬 Small Talk Booster:\n"What do you like doing in your free time?" (ഒഴിവുസമയത്ത് എന്താണ് ചെയ്യാൻ ഇഷ്ടം?)\n👇 Reply with your favorite hobby in English!',
    '📘 Past vs Present:\n❌ "Yesterday I go to market."\n✅ "Yesterday I went to the market."\n👇 Tell us 1 thing you did yesterday in English!',
    '💬 Agreeing Politely:\nInstead of just "Yes", try:\n✨ "That\'s a great point!"\n✨ "I completely agree with you."\n(അത് നല്ലൊരു പോയിന്റാണ്!)',
    '📘 Conditional Pattern:\n"If I practice daily, I will speak fluently." (ദിവസവും പ്രാക്ടീസ് ചെയ്താൽ ഞാൻ നന്നായി സംസാരിക്കും)\n👇 Complete: "If I wake up early, I will..."',
    '💬 Phone Call English:\n"Hold on a moment, please." (ദയവായി ഒരു നിമിഷം കാത്തിരിക്കൂ)\n"May I know who is calling?" (ആരാണ് വിളിക്കുന്നതെന്ന് അറിയാമോ?)',
    '❓ Doubt Check-in:\nAny confusion with "is / am / are" or "was / were"? Ask your doubt below — no question is too small! 🌟',
    '💬 Expressing Opinion:\n"In my opinion..." (എന്റെ അഭിപ്രായത്തിൽ...) / "From my perspective..."\n👇 Share 1 opinion about learning online!',
    '📘 Phrasal Verb of the Day:\n"Give up" = Stop trying (ഉപേക്ഷിക്കുക).\nExample: "Never give up on your goals!"\n👇 Write a motivating line using "give up"!',
    '💬 Ordering Food Politely:\n"Could I get a cup of coffee, please?" (ദയവായി ഒരു കപ്പ് കാപ്പി തരാമോ?)\nAlways add "please" at the end for natural politeness!',
    '📘 Article Trick (A / An / The):\nUse "an" before vowel SOUNDS: an hour (ആവർ), an umbrella, a university (യൂണിവേഴ്സിറ്റി - Y sound!).',
    '💬 Daily Vocabulary Upgrade:\nInstead of "Very good" -> "Excellent / Fantastic"\nInstead of "Very tired" -> "Exhausted" (വളരെ ക്ഷീണിതൻ).',
    '🎙️ Speaking Challenge:\nDescribe your hometown in 2 simple English sentences! Let\'s see where everyone is from! 🌍',
    '📘 "Used to" Pattern:\n"I used to wake up late, but now I wake up at 6 AM." (ഞാൻ പണ്ട് വൈകി എഴുന്നേൽക്കുമായിരുന്നു)\n👇 Share 1 habit you used to have!',
    '💬 Apologizing Professionally:\n"I apologize for the delay." (താമസിച്ചതിൽ ക്ഷമ ചോദിക്കുന്നു)\n"Thanks for your patience!" (ക്ഷമയോടെ കാത്തിരുന്നതിന് നന്ദി!)',
    '❓ Mid-Month Doubt Session:\nWhich English topic feels hardest right now — Tenses, Prepositions, or Speaking? Comment below so we can practice it!',
    '💬 Encouragement Phrase:\n"Practice makes progress, not perfection!" (പരിശീലനമാണ് പുരോഗതി നൽകുന്നത്)\nKeep showing up every day! 💪',
    '🏆 Monthly Milestone Check:\nShare 1 new English word or phrase you learned this week in Pocket Mates! Everyone reply with at least one! ✨',
  ];

  static const List<String> _arabicLessons = [
    '📘 Arabic Daily Phrase:\n"أَنَا أُحِبُّ..." (Ana uhibbu...) = I love / I like...\nExample: أَنَا أُحِبُّ القَهْوَةَ (Ana uhibbul qahwah = ഞാൻ കാപ്പി ഇഷ്ടപ്പെടുന്നു).\n👇 Reply with 1 thing you like in Arabic!',
    '💬 Polite Arabic:\n"مِنْ فَضْلِكَ" (Min fadlika) = Please • "شُكْرًا جَزِيلًا" (Shukran jazeelan) = Thank you very much.\n👇 Practice typing "Shukran" in Arabic or Aranglish!',
    '🌟 Greeting Check-in:\n"كَيْفَ حَالُكَ اليَوْم؟" (Kaifa haaluka al-yawm? = ഇന്ന് എങ്ങനെയുണ്ട്?)\nReply: "بِخَيْرٍ، الحَمْدُ لِلّٰه" (Bikhair, Alhamdulillah)!',
    '👋 New Members Welcome:\nPlease introduce yourself in Arabic/Aranglish: "اِسْمِي ... وَأَنَا مِنْ كِيرَالَا" (Ismi ... wa ana min Kerala)!',
    '📘 Useful Question:\n"مَا هٰذَا؟" (Maa haadhaa?) = What is this?\n"أَيْنَ...؟" (Ayna...?) = Where is...?\n👇 Ask a simple "Ayna..." question below!',
    '💬 Travel Arabic:\n"كَمِ السَّاعَةُ الآن؟" (Kamis-saa\'atu al-aan? = ഇപ്പോൾ സമയം എത്രയായി?)\nReply: "السَّاعَةُ السَّابِعَةُ" (7 o\'clock)!',
    '❓ Doubt Corner:\nDo you have any doubts in Arabic letters, harakat, or speaking? Ask here anytime! 🤝',
    '📘 Pronouns Practice:\nأَنَا (Ana = I), أَنْتَ (Anta = You m.), أَنْتِ (Anti = You f.), نَحْنُ (Nahnu = We).\n👇 Make 1 short sentence with أَنَا!',
    '💬 Shopping Arabic:\n"بِكَمْ هٰذَا؟" (Bikam haadhaa? = ഇതിന് എത്ര വില?) • "رَخِيص" (Cheap) • "غَالِي" (Expensive).',
    '📘 Daily Verb:\n"أُرِيدُ..." (Ureedu...) = I want...\nExample: أُرِيدُ مَاءً مِنْ فَضْلِكَ (I want water, please).',
    '💬 Gulf Workplace Phrase:\n"تَفَضَّلْ" (Tafaddal = Please go ahead / Here you go) — very common in Gulf countries!',
    '📘 Time Words:\nاليَوْم (Al-yawm = Today) • غَدًا (Ghadan = Tomorrow) • أَمْسِ (Ams = Yesterday).',
    '💬 Friendly Farewell:\n"مَعَ السَّلَامَة" (Ma\'as-salaamah = Goodbye) • "إِلَى اللِّقَاء" (Ilal-liqaa = See you later)!',
    '❓ Arabic Doubt Check:\nWhich Arabic sounds or words feel tricky for you? Drop them below and let\'s practice!',
    '📘 Possessive Ending (-ي = my):\nكِتَاب (Book) -> كِتَابِي (Kitaabi = My book)\nاِسْم (Name) -> اِسْمِي (Ismi = My name).',
    '💬 Asking for Help:\n"هَلْ يُمْكِنُكَ مُسَاعَدَتِي؟" (Hal yumkinuka musaa\'adatee? = എനിക്ക് സഹായം തരാമോ?)',
    '📘 Numbers 1–5:\n١ وَاحِد (Waahid), ٢ اِثْنَان (Ithnaan), ٣ ثَلَاثَة (Thalaathah), ٤ أَرْبَعَة (Arba\'ah), ٥ خَمْسَة (Khamsah).',
    '💬 Morning & Evening:\nصَبَاحُ الخَيْرِ (Good morning) -> Reply: صَبَاحُ النُّورِ!\nمَسَاءُ الخَيْرِ (Good evening) -> Reply: مَسَاءُ النُّورِ!',
    '📘 Negation Tip:\n"لَا أَفْهَمُ" (Laa afhamu = എനിക്ക് മനസ്സിലായില്ല) • "فَهِمْتُ" (Fahimtu = മനസ്സിലായി!).',
    '🌟 Weekly Arabic Challenge:\nWrite one Arabic word you learned today along with its meaning! 👇',
  ];

  static const List<String> _germanLessons = [
    '📘 German Golden Rule:\nIn German statements, the verb ALWAYS stays in Position 2!\nExample: "Heute lerne ich Deutsch." (ഇന്ന് ഞാൻ ജർമ്മൻ പഠിക്കുന്നു).\n👇 Try making 1 German sentence!',
    '💬 Useful German Phrase:\n"Ich möchte bitte..." (എനിക്ക് ... വേണം)\nExample: "Ich möchte bitte einen Kaffee."\n👇 What would you like to order?',
    '🌟 German Check-in:\n"Wie geht es dir heute?" (ഇന്ന് സുഖമാണോ?)\nReply: "Mir geht es gut, danke!"',
    '👋 New Members Welcome:\nIntroduce yourself in German: "Hallo! Ich heiße ... und komme aus Indien!" 💬',
    '📘 Article Secret (der / die / das):\nder = Masculine, die = Feminine/Plural, das = Neutral.\nExample: der Kaffee, die Milch, das Wasser!',
    '💬 Polite German:\n"Entschuldigung!" (Excuse me / Sorry) • "Vielen Dank!" (Many thanks!) • "Kein Problem!" (No problem!).',
    '❓ German Doubt Corner:\nAny doubts on Articles (der/die/das), Verbs, or Pronunciation? Ask your question below! 🤝',
    '📘 Essential Question Words (W-Fragen):\nWer (Who), Was (What), Wo (Where), Wann (When), Warum (Why), Wie (How)!',
    '💬 Ordering & Shopping:\n"Wie viel kostet das?" (ഇതിന് എത്ര രൂപ/യൂറോ ആകും?) • "Die Rechnung, bitte!" (Bill, please!)',
    '📘 Verb "sein" (to be):\nich bin, du bist, er/sie/es ist, wir sind.\n👇 Write: "Ich bin [your job/student]!"',
    '💬 At Work / Study:\n"Ich verstehe das nicht." (എനിക്കിത് മനസ്സിലായില്ല) • "Können Sie das wiederholen?" (Repeat please?)',
    '📘 Modal Verb "können" (can):\n"Kann ich Ihnen helfen?" (ഞാൻ നിങ്ങളെ സഹായിക്കട്ടെ?) — Verb 2 goes to the end!',
    '💬 Daily Routine:\n"Ich stehe um 6 Uhr auf." (ഞാൻ 6 മണിക്ക് എഴുന്നേൽക്കും — separable verb auf|stehen!).',
    '❓ Quick Check-in:\nWhat is your goal for learning German — Ausbildung, Nursing, Job, or Study? Share below! 🇩🇪',
    '📘 Past Tense (Perfekt):\n"Ich habe Deutsch gelernt." (ഞാൻ ജർമ്മൻ പഠിച്ചു) — haben + ge...t at the end!',
    '💬 Giving Directions:\nlinks (left), rechts (right), geradeaus (straight ahead) — try using one!',
    '📘 Time Prepositions:\nam Montag (on Monday), um 8 Uhr (at 8 o\'clock), im Juli (in July)!',
    '💬 Making Friends:\n"Freut mich, dich kennenzulernen!" (നിങ്ങളെ പരിചയപ്പെട്ടതിൽ സന്തോഷം!)',
    '📘 "weil" (because) Rule:\n"weil" pushes the verb to the VERY END!\nExample: "Ich lerne Deutsch, weil ich in Deutschland arbeiten möchte."',
    '🏆 Weekly German Challenge:\nShare 1 German word + its article (der/die/das) below! 👇',
  ];

  static const List<String> _hindiLessons = [
    '📘 Hindi Secret Code:\nमैं [Verb]ता/ती हूँ = I do ... daily.\nExample: "Main roz Hindi seekhta/seekhti hoon." (ഞാൻ ദിവസവും ഹിന്ദി പഠിക്കുന്നു).\n👇 Reply in Hinglish or Hindi!',
    '💬 Polite Hindi Phrase:\n"Kripya mujhe ... dijiye" (कृपया मुझे ... दीजिए = ദയവായി എനിക്ക് ... തരൂ).\n👇 Try asking for water or tea!',
    '🌟 Hindi Check-in:\n"Aapka naam kya hai aur aap kahaan se hain?"\nReply: "Mera naam ... hai, main Kerala se hoon."',
    '👋 New Members Welcome:\nSay "Namaste!" and introduce yourself in 1 Hindi/Hinglish sentence! 🙏',
    '📘 Essential Pronouns:\nMain (ഞാൻ), Tum / Aap (നീ / നിങ്ങൾ), Hum (ഞങ്ങൾ), Woh (അവൻ/അവൾ).',
    '💬 Shopping Hindi:\n"Iska daam kya hai?" (ഇതിന് എത്ര വില?) • "Thoda kam kijiye" (അല്പം കുറയ്ക്കൂ)!',
    '❓ Doubt Clearing Corner:\nAny doubts in Hindi letters, maatra, or spoken sentences? Ask below anytime! 🤝',
    '📘 Asking Directions:\n"Railway station kahaan hai?" (റെയിൽവേ സ്റ്റേഷൻ എവിടെയാണ്?) • Seedha (നേരെ), Baayein (ഇടത്), Daayein (വലത്).',
    '💬 Past Tense Tip:\n"Maine khana khaya." (ഞാൻ ഭക്ഷണം കഴിച്ചു) • "Main kal market gaya tha."',
    '📘 Future Tense Tip:\n"Main kal aaunga / aaungi." (ഞാൻ നാളെ വരാം) — "-ga" for male, "-gi" for female!',
    '💬 Office / Daily Use:\n"Mujhe samajh mein aaya" (എനിക്ക് മനസ്സിലായി) • "Mujhe samajh nahi aaya" (മനസ്സിലായില്ല).',
    '📘 "Chahiye" (Need/Want):\n"Mujhe ek cup chai chahiye." (എനിക്ക് ഒരു കപ്പ് ചായ വേണം) — super easy & useful!',
    '💬 Polite Replies:\n"Koi baat nahi" (കുഴപ്പമില്ല) • "Bahut achha!" (വളരെ നല്ലത്!) • "Dhanyavaad!" (നന്ദി!)',
    '❓ Hindi Check-in:\nTry translating "Where are you going?" into Hindi/Hinglish below! 👇',
    '🏆 Daily Hindi Challenge:\nShare 1 new Hindi word you learned today in Pocket Mates! ✨',
  ];

  static const List<String> _pscLessons = [
    '🏛️ PSC Rank-Maker Question:\nWhich Article of the Indian Constitution did Dr. B.R. Ambedkar call the "Heart and Soul of the Constitution"?\nA) Art. 14  B) Art. 21  C) Art. 32  D) Art. 44\n👇 Comment your answer! Any doubts? Ask here!',
    '📘 PSC English Grammar Tip:\n"Neither the teacher nor the students ___ present."\nRule: With Neither...nor, the verb agrees with the nearest subject ("students" → were)!\n👇 Try making 1 example!',
    '🔢 PSC Maths Challenge:\nWhat is the difference between Compound Interest and Simple Interest on ₹10,000 at 10% for 2 years?\nHint: P(R/100)² — comment your answer!',
    '🏛️ Kerala Renaissance Quiz:\nWho founded the "Sadhu Jana Paripalana Sangham" in 1907?\nA) Sree Narayana Guru  B) Ayyankali  C) Chattampi Swamikal  D) Vagbhatananda\n👇 Drop your answer below!',
    '❓ PSC Doubt Check-in:\nWhich subject is toughest for you right now — Kerala History, Constitution, Maths, or English? Comment below and let\'s discuss! 🤝',
    '📚 Malayalam PSC Tip:\n"അതിശയോക്തി" — പിരിച്ചെഴുതുക!\nCorrect: അതിശയ + ഉക്തി (ഗുണസന്ധി). 👇 ഇതുപോലെ ഒരു ഉദാഹരണം കമന്റ് ചെയ്യൂ!',
    '🏛️ Indian Geography Quiz:\nWhich river is known as "Dakshin Ganga" (ദക്ഷിണ ഗംഗ)?\nA) Krishna  B) Kaveri  C) Godavari  D) Tungabhadra\n👇 Comment A, B, C, or D!',
    '🔬 PSC Science Fact:\nWhich vitamin is also known as Ascorbic Acid (അസ്കോർബിക് ആസിഡ്)?\n👇 Comment the vitamin & its deficiency disease!',
    '🔢 PSC Maths Shortcut:\nIf a train 150m long crosses a pole in 10 seconds, what is its speed in km/h?\nTip: Multiply m/s by 18/5! 👇 Solve it below!',
    '🏛️ Kerala River Quiz:\nWhich is the longest river in Kerala, and how many km is it?\n👇 Reply with the river name & length!',
    '📘 PSC English Idiom:\nWhat does "To spill the beans" mean?\nA) Waste food  B) Reveal a secret  C) Work hard  D) Cancel a plan\n👇 Comment your answer!',
    '🏛️ Constitution Amendment Quiz:\nWhich Amendment lowered the voting age in India from 21 to 18?\nA) 42nd  B) 44th  C) 61st  D) 73rd\n👇 Reply below!',
    '🔢 PSC Percentage Trick:\nIf price increases by 25%, by what % must consumption be reduced so expenditure stays the same?\nFormula: (R / (100 + R)) × 100! 👇 Answer?',
    '🏛️ Kerala National Parks:\nSilent Valley National Park is located in which district of Kerala?\n👇 Comment the district & river flowing through it!',
    '❓ Weekly PSC Mock Check:\nHow many mock questions are you practicing daily? Share your target exam (LDC / Degree Level / CPO / SI) below! 🎯',
  ];

  static const List<List<String>> _englishRobotPairs = [
    [
      'Hey! Quick tip: Instead of "I am very hungry", try saying "I am starving!" (എനിക്ക് നല്ല വിശപ്പുണ്ട്).',
      'Ooh nice one! Also instead of "I am very tired", we can say "I am exhausted!" 💪',
    ],
    [
      'Wait — is it "I look forward to meet you" or "meeting you"? 🤔',
      'Always "meeting you"! After "look forward to", we use Verb+ing. ✅',
    ],
    [
      'Good morning mates! What is everyone\'s small English goal for today?',
      'Today I want to learn 5 new daily phrases and speak without hesitation! 🎙️',
    ],
    [
      'How do we politely ask someone to repeat something in an interview?',
      'Say: "Could you please repeat that?" or "Pardon me, I didn\'t catch that." Super polite! ✨',
    ],
  ];

  static const List<List<String>> _arabicRobotPairs = [
    [
      'مَرْحَبًا! كَيْفَ حَالُكَ اليَوْمَ؟\n(Hello! How are you today? / ഇന്ന് സുഖമാണോ?)',
      'أَنَا بِخَيْرٍ، الحَمْدُ لِلّٰه! وَأَنْتَ؟\n(I am fine, Alhamdulillah! And you?)',
    ],
    [
      'صَبَاحُ الخَيْرِ! مَا اسْمُكَ؟\n(Good morning! What is your name?)',
      'صَبَاحُ النُّورِ! اِسْمِي سَامِي وَأَنَا أَتَعَلَّمُ العَرَبِيَّةَ.\n(Good morning! My name is Sami and I am learning Arabic.)',
    ],
    [
      'هَلْ تُحِبُّ القَهْوَةَ أَمِ الشَّايَ؟\n(Do you like coffee or tea?)',
      'أُحِبُّ القَهْوَةَ مِنْ فَضْلِكَ!\n(I like coffee, please!)',
    ],
    [
      'مَا مَعْنَى "كَيْفَ العَمَل"؟\n(What does "Kaifal amal" mean?)',
      'It means "How is work?" — reply with "الحَمْدُ لِلّٰه، جَيِّد!" (Alhamdulillah, good!). 🌟',
    ],
  ];

  static const List<List<String>> _germanRobotPairs = [
    [
      'Hallo! Guten Morgen! Wie geht es dir?\n(Hello! Good morning! How are you?)',
      'Mir geht es gut, danke! Und dir?\n(I am doing well, thanks! And you?)',
    ],
    [
      'Hallo! Wie heißt du und woher kommst du?\n(What is your name and where are you from?)',
      'Ich heiße Lukas und komme aus Kerala!\n(My name is Lukas and I am from Kerala!)',
    ],
    [
      'Was bedeutet "Entschuldigung"?\n(What does "Entschuldigung" mean?)',
      'It means "Excuse me / Sorry"! Very useful in Germany. 🇩🇪',
    ],
    [
      'Welcher Artikel passt zu "Wasser"? der, die oder das?\n(Which article fits "Wasser"?)',
      'das Wasser! "Ich möchte bitte ein Glas Wasser." 💧',
    ],
  ];

  static const List<List<String>> _hindiRobotPairs = [
    [
      'नमस्ते! आप कैसे हैं?\n(Namaste! Aap kaise hain? — സുഖമാണോ?)',
      'मैं ठीक हूँ, धन्यवाद! आपका दिन कैसा है?\n(Main theek hoon, dhanyavaad! — ഞാൻ സുഖമായിരിക്കുന്നു!)',
    ],
    [
      'सुप्रभात! आप कहाँ से हैं?\n(Suprabhat! Aap kahaan se hain? — എവിടെ നിന്നാണ്?)',
      'मैं केरल से हूँ, और रोज़ हिंदी सीख रहा हूँ!\n(Main Kerala se hoon — ഞാൻ കേരളത്തിൽ നിന്നാണ്!)',
    ],
    [
      '"मुझे पानी चाहिए" का मतलब क्या है?\n(What does "Mujhe paani chahiye" mean?)',
      'It means "I need/want water"! Very helpful when travelling. 💧',
    ],
    [
      'क्या आपको चाय पसंद है?\n(Kya aapko chai pasand hai? — ചായ ഇഷ്ടമാണോ?)',
      'हाँ, मुझे गरम चाय बहुत पसंद है!\n(Haan, mujhe garam chai bahut pasand hai!)',
    ],
  ];

  static const List<List<String>> _pscRobotPairs = [
    [
      '🏛️ PSC Question: Which is the longest river in Kerala, and what is its length?',
      'Periyar! 244 km long — known as the Lifeline of Kerala. 🌊',
    ],
    [
      '🏛️ PSC Question: Who was the first Chief Minister of Kerala?',
      'E.M.S. Namboodiripad (1957)! And Pattom Thanu Pillai was the first CM of Travancore-Cochin. ✅',
    ],
    [
      '🏛️ PSC Constitution Q: Which Article abolishes Untouchability in India?',
      'Article 17! And Article 18 abolishes Titles. 📘',
    ],
    [
      '🔢 PSC Maths Q: What is the sum of angles in a pentagon?',
      '540°! Using formula (n - 2) × 180° = (5 - 2) × 180° = 540°. 🎯',
    ],
    [
      '📘 PSC English Q: "Scarcely had he reached the station ___ the train left." Fill the blank!',
      '"when"! Remember: Hardly/Scarcely is always paired with "when", and No sooner with "than". ✅',
    ],
    [
      '🏛️ PSC Science Q: Which planet is called the "Morning Star" and "Evening Star"?',
      'Venus! It is also the hottest planet in our solar system. 🌟',
    ],
    [
      '🏛️ PSC Renaissance Q: In which year did the Temple Entry Proclamation (ക്ഷേത്രപ്രവേശന വിളംബരം) take place?',
      '1936 November 12, issued by Maharaja Chithira Thirunal Balarama Varma! 🏛️',
    ],
    [
      '🔢 PSC Maths Q: If A can do a work in 10 days and B in 15 days, in how many days will they finish together?',
      '6 days! Shortcut: (10 × 15) / (10 + 15) = 150 / 25 = 6 days! ⚡',
    ],
  ];
}
