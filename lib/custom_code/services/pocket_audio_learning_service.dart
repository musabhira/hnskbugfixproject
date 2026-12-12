import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:pocket_mates_app/custom_code/services/arabic_tts_text.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';

class PocketAudioTrack {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String trackGroup; // 'english' | 'psc'
  final String languageCode; // 'en-IN', 'en-US', 'ml-IN'
  final String durationLabel;
  final bool isFreePreview;
  final String? audioUrl;
  final List<String> scriptLines;
  final List<String>? fallbackEnglishLines;

  const PocketAudioTrack({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.trackGroup,
    required this.languageCode,
    required this.durationLabel,
    this.isFreePreview = false,
    this.audioUrl,
    required this.scriptLines,
    this.fallbackEnglishLines,
  });
}

class PocketAudioLearningService {
  PocketAudioLearningService._();
  static final PocketAudioLearningService instance =
      PocketAudioLearningService._();

  static const MethodChannel _mediaChannel =
      MethodChannel('com.poketmates.app/audio_media');

  static const String _kAudioPassExpiryKey =
      'pocket_audio_rewarded_pass_expiry_ms';

  final ValueNotifier<PocketAudioTrack?> currentTrackNotifier =
      ValueNotifier<PocketAudioTrack?>(null);
  final ValueNotifier<bool> isPlayingNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<double> playbackSpeedNotifier =
      ValueNotifier<double>(1.0);
  final ValueNotifier<int> currentLineIndexNotifier = ValueNotifier<int>(0);
  final ValueNotifier<bool> hasActivePassNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<List<PocketAudioTrack>> dynamicPscTracksNotifier =
      ValueNotifier<List<PocketAudioTrack>>(<PocketAudioTrack>[]);

  final FlutterTts _tts = FlutterTts();
  AudioPlayer? _urlPlayer;
  bool _initialized = false;
  int _playSessionToken = 0;
  DateTime? _rewardedPassExpiry;
  List<PocketAudioTrack> _activePlaylist = builtInTracks;

  static const List<PocketAudioTrack> builtInTracks = [
    // ── ARABIC HEARING LIBRARY (ar-SA) ──
    PocketAudioTrack(
      id: 'ar_hearing_1',
      title: 'Arabic Hearing 1: التحيات اليومية (Daily Greetings)',
      subtitle: 'Essential Arabic greetings & polite expressions',
      category: 'Arabic Basics',
      trackGroup: 'arabic',
      languageCode: 'ar-SA',
      durationLabel: '3 min',
      isFreePreview: true,
      scriptLines: [
        'أهلاً وسهلاً بكم في الدرس الأول للاستماع باللغة العربية.',
        'السَّلامُ عَلَيْكُمْ. وَعَلَيْكُمُ السَّلامُ وَرَحْمَةُ اللَّهِ.',
        'صَباحُ الخَيْرِ. صَباحُ النُّورِ.',
        'كَيْفَ حالُكَ اليَوْمَ؟ أَنا بِخَيْرٍ، الحَمْدُ لِلَّهِ.',
        'مَا اسْمُكَ؟ اسْمِي عُمَرُ، تَشَرَّفْتُ بِمَعْرِفَتِكَ.',
        'شُكْراً جَزِيلاً لَكَ. عَفْواً، أَهْلاً بِكَ دائِماً.',
      ],
      fallbackEnglishLines: [
        'Ahlan wa sahlan. As-salamu alaykum.',
        'Sabah al-khair. Kayfa haluka al-yawm?',
        'Ana bi-khair, alhamdulillah. Shukran jazilan.',
      ],
    ),
    PocketAudioTrack(
      id: 'ar_hearing_2',
      title: 'Arabic Hearing 2: في المقهى والسوق (Cafe & Market)',
      subtitle: 'Ordering coffee, asking prices & polite requests',
      category: 'Arabic Conversation',
      trackGroup: 'arabic',
      languageCode: 'ar-SA',
      durationLabel: '3 min',
      isFreePreview: true,
      scriptLines: [
        'مَرْحَباً، أُرِيدُ قَهْوَةً عَرَبِيَّةً مِنْ فَضْلِكَ.',
        'بِكُلِّ سُرُورٍ، هَلْ تُرِيدُهَا مَعَ السُّكَّرِ أَمْ بِدُونِهِ؟',
        'بِدُونِ سُكَّرٍ، وَكَأْسَ ماءٍ بارِدٍ أَيْضاً.',
        'كَمْ حِسابُ القَهْوَةِ؟ عَشَرَةُ رِيالاتٍ فَقَطْ.',
        'تَفَضَّلْ، وَجَزاكَ اللَّهُ خَيْراً. مَعَ السَّلامَةِ.',
      ],
      fallbackEnglishLines: [
        'Marhaban, uridu qahwatan arabiyyatan min fadlik.',
        'Bi-kulli surur, hal turiduha ma-as-sukkar am bi-dunih?',
        'Bi-duni sukkar, wa kasa ma-in baridin aydan.',
        'Kam hisab al-qahwa? Asharatu riyalat faqat.',
        'Tafaddal, wa jazakallahu khayran. Ma as-salamah.',
      ],
    ),
    PocketAudioTrack(
      id: 'ar_hearing_3',
      title: 'Arabic Hearing 3: الأرقام والوقت (Numbers & Time)',
      subtitle: 'Counting 1–10 & asking the time in slow Aranglish',
      category: 'Arabic Basics',
      trackGroup: 'arabic',
      languageCode: 'ar-SA',
      durationLabel: '3 min',
      isFreePreview: true,
      scriptLines: [
        'وَاحِد، اِثْنَان، ثَلَاثَة، أَرْبَعَة، خَمْسَة.',
        'سِتَّة، سَبْعَة، ثَمَانِيَة، تِسْعَة، عَشَرَة.',
        'كَمِ السَّاعَةُ الآنَ؟ السَّاعَةُ الثَّامِنَةُ صَبَاحاً.',
        'مَتَى يَبْدَأُ الدَّرْسُ؟ فِي السَّاعَةِ التَّاسِعَةِ.',
      ],
      fallbackEnglishLines: [
        'Wahid, ithnan, thalatha, arba-a, khamsa.',
        'Sitta, sab-a, thamaniya, tis-a, ashara.',
        'Kam is-sa-atul an? As-sa-atu ath-thamina sabahan.',
        'Mata yabda-ud dars? Fis-sa-atit tasi-ah.',
      ],
    ),
    PocketAudioTrack(
      id: 'ar_hearing_4',
      title: 'Arabic Hearing 4: الاتجاهات والسفر (Travel & Directions)',
      subtitle: 'Asking for airport, hotel & directions in slow Aranglish',
      category: 'Arabic Conversation',
      trackGroup: 'arabic',
      languageCode: 'ar-SA',
      durationLabel: '3 min',
      isFreePreview: true,
      scriptLines: [
        'لَوْ سَمَحْتَ، أَيْنَ الْمَطَارُ؟',
        'اِذْهَبْ مُبَاشَرَةً ثُمَّ اتَّجِهْ يَمِيناً.',
        'أُرِيدُ الذَّهَابَ إِلَى الْفُنْدُقِ.',
        'شُكْراً لِمُسَاعَدَتِكَ، رِحْلَةً سَعِيدَةً.',
      ],
      fallbackEnglishLines: [
        'Law samaht, ayna al-matar?',
        'Idh-hab mubasharatan thumma ittajih yaminan.',
        'Uridu adh-dhahab ilal funduq.',
        'Shukran li-musa-adatik, rihlatan sa-idah.',
      ],
    ),

    // ── GERMAN HEARING LIBRARY (de-DE) ──
    PocketAudioTrack(
      id: 'de_hearing_1',
      title: 'German Hearing 1: Guten Tag! (Daily Greetings)',
      subtitle: 'Clear German greetings & self-introduction',
      category: 'German Basics',
      trackGroup: 'german',
      languageCode: 'de-DE',
      durationLabel: '3 min',
      isFreePreview: true,
      scriptLines: [
        'Willkommen bei PoketMates Deutsch Hören.',
        'Guten Morgen! Wie geht es Ihnen heute?',
        'Mir geht es sehr gut, danke. Und Ihnen?',
        'Ich heiße Anna und komme aus München.',
        'Freut mich sehr, Sie kennenzulernen! Bis bald.',
      ],
    ),
    PocketAudioTrack(
      id: 'de_hearing_2',
      title: 'German Hearing 2: Im Café (Ordering & Travel)',
      subtitle: 'Polite German conversation at a café',
      category: 'German Conversation',
      trackGroup: 'german',
      languageCode: 'de-DE',
      durationLabel: '3 min',
      isFreePreview: true,
      scriptLines: [
        'Hallo! Ich hätte gern einen Kaffee mit Milch, bitte.',
        'Sehr gern. Möchten Sie auch ein Stück Kuchen?',
        'Ja, bitte ein Stück Apfelkuchen. Was kostet das zusammen?',
        'Das macht sechs Euro fünfzig. Vielen Dank und schönen Tag!',
      ],
    ),

    // ── ENGLISH AUDIO LIBRARY (Indian English en-IN • Stories & Two-Person Dialogues) ──
    PocketAudioTrack(
      id: 'en_story_twist_1',
      title: 'Story 1: The Midnight Train & The Brass Watch (Twist)',
      subtitle: 'A quiet night journey with an unforgettable twist',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: true,
      scriptLines: [
        'Welcome to PoketMates English Hearing. Put on your headphones, relax, and listen slowly to this story.',
        'Chapter one: The Rain at Platform Four.',
        'It was half past eleven on a rainy Friday night when Arjun boarded the last sleeper train from Ernakulam.',
        'His compartment was almost empty, except for an elderly gentleman in a neat grey coat sitting quietly by the window.',
        'On the small folding table between them rested an old brass pocket watch that ticked with a steady, soothing rhythm.',
        'Excuse me, Arjun said politely, that is a remarkable watch. Does it belong to your family?',
        'The old man smiled gently. Not mine originally, he replied. Forty years ago, a young stranger gave it to me on this exact train when I had lost my wallet and my ticket.',
        'He told me to pass it forward only when I met someone who truly needed a second chance, the old man continued.',
        'Arjun looked down at his own suitcase. Inside was a crumpled resignation letter he had been too afraid to hand over at his office.',
        'I have spent five years running away from my own mistakes, Arjun admitted softly. I do not even know why I bought this ticket tonight.',
        'Before Arjun could finish, the ticket examiner walked in, checked their tickets, and paused in surprise when he saw the old man.',
        'Sir, the examiner whispered respectfully, the station master told us you retired from the railway thirty years ago. Why do you still take this midnight route every Friday?',
        'The old man winked at Arjun, stood up as the train slowed into Thrissur, and placed the brass watch gently into Arjun’s palm.',
        'Wait, Arjun called out, you forgot your watch! What is your name?',
        'The old man stepped onto the misty platform and smiled back: Check the inside of the lid, young man.',
        'When Arjun clicked the brass lid open under the yellow cabin light, two things stared back at him.',
        'Engraved on the silver inner plate was the name of Arjun’s own grandfather, who had disappeared from service forty years ago.',
        'And tucked beneath the glass was a folded train pass with a single line written in blue ink: Never quit on a rainy night. Go back tomorrow and rebuild.',
        'Arjun stared out the window, but the platform was already empty. Yet for the first time in years, he knew exactly what to do at sunrise.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_dialogue_1',
      title: 'Dialogue 1: Two Friends Reuniting at a Cafe',
      subtitle: 'Natural two-person English conversation (Speaker A & B)',
      category: 'Two-Person Dialogues',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: true,
      scriptLines: [
        'Listen to two old college friends, Meera and Karthik, catching up at a quiet coffee shop.',
        'Meera says: Karthik! Wait a second, is that really you? I almost did not recognize you without your college backpack!',
        'Karthik laughs: Meera! What a pleasant surprise! It has been what, almost four years since graduation?',
        'Meera says: Four years and three months, to be exact. Grab a chair! What are you doing in this part of town?',
        'Karthik replies: Honestly, I just finished a client meeting across the street. How have you been? Still working in design?',
        'Meera says: Yes and no. I started as a junior designer, then last year I moved into product strategy. It was terrifying at first, to be honest.',
        'Karthik asks: Really? What made it scary? You were always the most confident person in our studio!',
        'Meera smiles: Thank you, though I did not feel confident at all. Suddenly I had to present ideas to senior directors in English every Monday morning.',
        'Karthik nods: Oh, I completely relate to that. In my first job, my voice used to shake whenever I spoke on a team call.',
        'Meera asks: So how did you get over it? You sound completely relaxed right now.',
        'Karthik laughs: Two simple tricks. First, I stopped trying to sound like a movie actor and started speaking slowly in my own natural voice.',
        'Karthik continues: Second, I listened to short English stories and conversations during my bus commute every morning so phrases came naturally.',
        'Meera says: That actually makes so much sense! When you hear good grammar repeatedly, you do not have to translate in your head.',
        'Karthik agrees: Exactly! Anyway, let me order two filter coffees. You owe me the full story of your new project!',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_2',
      title: 'Story 2: The Locked Room in Malabar (Mystery Twist)',
      subtitle: 'Slow suspense story with clever English grammar',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'When Devika inherited her great-aunt’s ancestral house near Kozhikode, the lawyer handed her a heavy iron key ring and a single warning.',
        'Every room is yours, the lawyer said carefully, except the small study at the end of the corridor. Never open it after sunset.',
        'Naturally, on her very first rainy evening, Devika walked down the wooden hallway with a bright flashlight in her hand.',
        'The iron lock was rusted, yet the key turned smoothly, as if someone had oiled it only days earlier.',
        'Inside the room, there were no cobwebs and no dust. Instead, a neat teak desk held an open ledger and a steaming cup of cardamom tea.',
        'Devika froze. She lived alone, and the main gate had been bolted from the inside.',
        'Suddenly, a calm voice spoke from the balcony behind her: You finally came earlier than I expected, Devika.',
        'She spun around to see an older woman in a white cotton sari, holding a watering can near the potted orchids.',
        'Who are you? Devika gasped. How did you get inside my house?',
        'The woman smiled warmly: Look closely at the signature on that ledger, child.',
        'Devika looked down. At the bottom of the page was her great-aunt’s signature, dated that very morning.',
        'The lawyer told you I had passed away in Mumbai, the woman said softly, because that was the only way to see if you would protect this home or sell it to builders.',
        'For three weeks, the great-aunt had been living in the garden cottage, watching Devika repair the leaking roof and feed the stray dogs.',
        'You passed the test with flying colours, she laughed. Now come, before the tea gets cold.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_dialogue_2',
      title: 'Dialogue 2: Job Interview — Handling Tough Questions',
      subtitle: 'Interviewer & Candidate speaking calmly back and forth',
      category: 'Two-Person Dialogues',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'Listen carefully to how Ananya handles a tricky interview question with calm, clear Indian English.',
        'Interviewer asks: Ananya, your resume looks solid, but I noticed you left your previous company after only eight months. Why should we trust you will stay here?',
        'Ananya replies calmly: Thank you for asking that directly. Leaving early was a difficult decision, and I learned a lot from it.',
        'Ananya continues: I joined a small startup hoping to handle customer operations, however, the project shut down when their main client pulled out.',
        'Interviewer nods: I see. Still, what happens if things get stressful or uncertain here as well?',
        'Ananya answers: That is fair to ask. During those eight months, even when budgets were tight, I stayed until the handover was completely finished and documented.',
        'Ananya adds: I am looking for a team where I can grow over the next three to five years, which is why your structured training program stood out to me.',
        'Interviewer smiles: That is a very thoughtful answer. Tell me, how do you handle disagreements with a teammate?',
        'Ananya replies: I prefer listening first to understand their side, then focusing on the shared goal rather than who is right.',
        'Interviewer concludes: Well said, Ananya. We will get back to you by Friday!',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_3',
      title: 'Story 3: The Taxi Driver’s Secret Envelope (Twist)',
      subtitle: 'Heartwarming story with a surprising final reveal',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'Vikram was running late for the most important presentation of his career in Bengaluru when his cab stopped at a red signal.',
        'Through the window, he noticed the driver glancing nervously at a folded brown envelope on the dashboard.',
        'Sir, if you do not mind, the driver said gently, could we stop for thirty seconds near the next post office? My daughter’s exam fee draft has to reach today.',
        'Vikram checked his watch. Every minute mattered, yet the driver’s hands were trembling slightly.',
        'Go ahead, Vikram said, take two minutes. I will wait right here.',
        'When the driver returned, his eyes were bright with relief. Thank you so much, sir, he said, and drove skilfully through a quiet shortcut.',
        'Vikram reached his client’s office ten minutes early. He walked into the glass boardroom, opened his laptop, and paused.',
        'Sitting at the head of the conference table was the company director — smiling straight at him.',
        'Before Vikram could introduce himself, the director said: Good morning, Vikram. My brother called me five minutes ago.',
        'Vikram blinked in confusion. Your brother? I do not think I have met him.',
        'The director laughed softly: You just rode in his cab. He drives part-time after retiring from the bank, and he told me you waited patiently so his granddaughter’s form could be posted on time.',
        'We can teach anyone technical skills, the director said, closing Vikram’s file. Kindness under pressure cannot be taught. Welcome aboard.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_4',
      title: 'Story 4: The Silent Violinist at the Metro',
      subtitle: 'Rich storytelling for slow English comprehension',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'Every evening at six, a young man stood near the metro exit holding a polished wooden violin case, yet he never played a single note.',
        'Commuters hurried past him, wondering why he carried an instrument he refused to open.',
        'One Friday, a curious schoolteacher named Priya stopped and asked: Excuse me, why do you stand here with a violin every evening without playing?',
        'The young man smiled shyly: I am waiting for someone who recognizes this sticker on the case.',
        'Priya leaned closer. Faded on the corner was the emblem of a small music school in Palakkad that had closed twenty years earlier.',
        'My father used to teach there, Priya whispered in astonishment.',
        'The young man’s eyes lit up: Then you must be Priya! Your father taught me for free when my family could not afford lessons. Today I returned from Vienna as an orchestra violinist, and this was the only way I knew to find his family and say thank you.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_dialogue_3',
      title: 'Dialogue 3: Doctor & Patient — Clear Everyday English',
      subtitle: 'Two-person conversation at a clinic',
      category: 'Two-Person Dialogues',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Patient says: Good morning, Doctor. I have been having a mild headache and feeling tired every afternoon for the past week.',
        'Doctor asks: Good morning, Kiran. Have you been getting enough sleep, or staring at screens late into the night?',
        'Patient admits: Honestly, I work until midnight on my laptop and barely drink two glasses of water during the day.',
        'Doctor smiles gently: That explains a lot. Your eyes and body are both asking for a break.',
        'Doctor advises: Try drinking water every hour, follow the twenty-twenty-twenty rule for your eyes, and sleep before eleven for one week.',
        'Patient says: That sounds simple enough. Do I need any strong tablets?',
        'Doctor replies: Not right now. Let us fix the routine first and check back next Monday.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_5',
      title: 'Story 5: The Painting Bought for Five Hundred Rupees',
      subtitle: 'Clever twist story for attentive listening',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'At a Sunday flea market in Fort Kochi, an antique collector spotted a dusty landscape painting leaning against a broken chair.',
        'Thinking the old shopkeeper did not know its value, the collector casually offered five hundred rupees.',
        'The shopkeeper shrugged, wrapped it in newspaper, and accepted the money.',
        'Back at his hotel, the collector excitedly wiped the dust off the bottom corner, expecting to see a famous artist’s signature.',
        'Instead, neatly written in fresh marker were the words: Painted last Tuesday by my twelve-year-old nephew — hope you enjoy it!',
        'The collector laughed out loud at his own cleverness. For once, he realized, he had paid the exact fair price for a lesson in humility.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_6',
      title: 'Story 6: The Last Seat on the Night Bus',
      subtitle: 'Warm story about patience and unexpected luck',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'It was pouring outside the Thrissur bus stand when Nisha finally grabbed the very last window seat on the night bus to Bengaluru.',
        'Just before the doors closed, an elderly woman carrying a heavy cloth bag stepped aboard, looking tired and lost.',
        'Without thinking twice, Nisha stood up and offered her window seat, deciding to stand near the front for the first hour.',
        'Halfway through the journey, the conductor tapped Nisha’s shoulder and pointed toward the front sleeper cabin.',
        'A passenger just cancelled at the previous stop, the conductor said. Take that lower berth — the old lady insisted I give it to you first.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_dialogue_4',
      title: 'Dialogue 4: Two Colleagues Solving a Deadline Crisis',
      subtitle: 'Professional polite teamwork conversation',
      category: 'Two-Person Dialogues',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Suresh says: Hey Divya, do you have a minute? The client just moved our presentation from Friday to tomorrow morning.',
        'Divya replies calmly: Okay, take a deep breath. Let us see what is already finished and what still needs work.',
        'Suresh says: The design slides are ready, but the financial numbers have not been double-checked yet.',
        'Divya suggests: Tell you what — I will verify the numbers for the next hour while you polish the summary slide. Then we review together at five.',
        'Suresh smiles in relief: That splits the load cleanly. Thanks for stepping up, Divya!',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_7',
      title: 'Story 7: The Clockmaker’s Apprentice',
      subtitle: 'Classic wisdom story with a twist ending',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'An impatient apprentice complained to his master clockmaker: Why do we spend two hours polishing tiny gears hidden inside the wooden case where nobody will ever see them?',
        'The master handed him a finished wall clock and said: Take this to the town square tomorrow and listen.',
        'The next morning, the apprentice proudly watched passersby admire the clock.',
        'Wait, he noticed, it runs silently without a single rattle, keeping exact time even in humid weather.',
        'When he returned, the master smiled: People may never see the hidden gears, yet those hidden gears are the exact reason they trust the clock.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_8',
      title: 'Story 8: The Wrong Number That Changed Everything',
      subtitle: 'Engaging conversational story in clear English',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'One quiet Sunday afternoon, Rohan’s phone rang from an unknown landline number.',
        'Hello, an excited voice asked, is this the bakery? I need a birthday cake for my son by six!',
        'Rohan smiled and replied gently: I am afraid you dialed the wrong number, sir. I am a software engineer.',
        'Before hanging up, the caller sighed: Oh dear, I am new in this town and have no idea which bakery is open on Sunday.',
        'Rohan happened to live right above the best bakery in the street. He walked downstairs, checked if they were open, and texted the man the location.',
        'Two weeks later, Rohan walked into a job interview — and the man who had ordered that cake was sitting on the panel.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_dialogue_5',
      title: 'Dialogue 5: Landlord & Tenant — Negotiating Rent Politely',
      subtitle: 'Real-life practical English dialogue',
      category: 'Two-Person Dialogues',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Tenant says: Good evening, Uncle. I wanted to talk about renewing our apartment lease for another year.',
        'Landlord says: Good evening, Deepa. I am glad you want to stay. You have kept the flat very neat.',
        'Tenant asks politely: Thank you! I noticed the renewal mentions a ten percent increase. Since I always pay on the first of every month, could we agree on five percent instead?',
        'Landlord thinks for a moment: Reliable tenants are hard to find. Alright, let us shake on five percent for the next twelve months.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_9',
      title: 'Story 9: The Secret of the Old Banyan Tree',
      subtitle: 'Calm descriptive English story with surprise ending',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'For fifty years, villagers believed a wish written on a dry leaf and tied to the old banyan tree would always come true.',
        'A sceptical journalist decided to spend one whole night under the branches to prove it was just superstition.',
        'At two in the morning, a bicycle stopped silently under the tree.',
        'Out stepped the village schoolmaster with a small lantern. Slowly, he untied the leaves, read each wish — a child needing spectacles, a farmer needing seeds — and quietly noted them in his pocketbook.',
        'The tree did not grant wishes, the journalist realized with wet eyes. A kind human being had been answering them silently for half a century.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_twist_10',
      title: 'Story 10: The Empty Suitcase at the Airport',
      subtitle: 'Final twist story for fluent listening',
      category: 'Twisty Stories',
      trackGroup: 'english',
      languageCode: 'en-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'Customs officer: Sir, your suitcase is completely empty except for a tiny jar of red soil. Why are you carrying an empty bag back from London?',
        'Traveler smiled: Twenty years ago, I left my village in Kerala with nothing in my pocket except this jar of red soil to remind me of home.',
        'Today I am returning permanently, and I kept the suitcase empty so I can fill it only with new memories here.',
      ],
    ),

    // ── PSC AUDIO LIBRARY (100% Indian English en-IN • Question → Answer) ─────
    PocketAudioTrack(
      id: 'psc_qa_renaissance_1',
      title: 'PSC Q&A 1: Kerala Renaissance Leaders & Years',
      subtitle: 'Question → Answer • Indian English (works on iOS & Android)',
      category: 'PSC Q&A Audio',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: true,
      scriptLines: [
        'Question: In which year was the S N D P Yogam founded by Sree Narayana Guru? Answer: 1903.',
        'Question: Who founded the Sadhujana Paripalana Sangham in 1907? Answer: Ayyankali.',
        'Question: Who started the Atmavidya Sangham? Answer: Vagbhatananda.',
        'Question: Who founded the Samatwa Samajam in 1836? Answer: Vaikunda Swamikal.',
        'Question: Who led the famous Villuvandi Yatra in 1893? Answer: Ayyankali.',
        'Question: Who organized the Misrabhojanam inter-dining at Cherai in 1917? Answer: Sahodaran Ayyappan.',
        'Question: Who established the Advaita Ashram at Aluva in 1913? Answer: Sree Narayana Guru.',
        'Question: Who is known as the Father of Kerala Renaissance? Answer: Sree Narayana Guru.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_qa_constitution_1',
      title: 'PSC Q&A 2: Indian Constitution — Key Articles',
      subtitle: 'Question → Answer • High-yield LDC & LGS Articles',
      category: 'PSC Q&A Audio',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: true,
      scriptLines: [
        'Question: Which Article did Doctor B R Ambedkar call the Heart and Soul of the Indian Constitution? Answer: Article 32, Right to Constitutional Remedies.',
        'Question: Which Article abolishes untouchability in India? Answer: Article 17.',
        'Question: Which Article guarantees Right to Education as a Fundamental Right? Answer: Article 21 A, added by the 86th Amendment.',
        'Question: From which country did India borrow Fundamental Rights? Answer: United States of America.',
        'Question: From which country did India borrow Directive Principles of State Policy? Answer: Ireland.',
        'Question: Which Amendment added the words Socialist, Secular, and Integrity to the Preamble? Answer: 42nd Amendment in 1976.',
        'Question: Which Article deals with Equality before Law? Answer: Article 14.',
        'Question: Which Article empowers the President to declare National Emergency? Answer: Article 352.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_qa_english_1',
      title: 'PSC Q&A 3: English Prepositions & Phrasal Verbs',
      subtitle: 'Question → Answer • Repeated PSC English Rules',
      category: 'PSC English',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Question: Which preposition follows the word Prefer? Answer: To. Example: I prefer tea to coffee.',
        'Question: Which preposition follows Senior, Junior, Superior, and Inferior? Answer: To. Example: He is senior to me.',
        'Question: Which preposition follows Congratulate? Answer: On. Example: She congratulated me on my success.',
        'Question: What is the meaning of the phrasal verb Call Off? Answer: Cancel.',
        'Question: What is the meaning of Put Off? Answer: Postpone.',
        'Question: What is the meaning of Put Out? Answer: Extinguish a fire.',
        'Question: Which preposition follows Accused? Answer: Of. Example: He was accused of theft.',
        'Question: Which preposition follows Abide? Answer: By. Example: We must abide by the rules.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_qa_maths_1',
      title: 'PSC Q&A 4: Maths & Mental Ability Shortcuts',
      subtitle: 'Question → Answer • Fast oral calculation tricks',
      category: 'PSC Maths',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Question: What is 24 percent of 50 using the swap trick? Answer: 50 percent of 24, which is 12.',
        'Question: If A finishes a work in 10 days and B in 15 days, how many days do they take together? Answer: 10 times 15 divided by 25, which equals 6 days.',
        'Question: If an item is sold at 10 percent profit and another at 10 percent loss for the same selling price, what is the net result? Answer: Always 1 percent loss.',
        'Question: What is the average of the first 15 consecutive odd numbers? Answer: 15.',
        'Question: What is the sum of angles inside any triangle? Answer: 180 degrees.',
        'Question: To convert speed from kilometres per hour to metres per second, what fraction do we multiply by? Answer: 5 by 18.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_qa_kerala_geo_1',
      title: 'PSC Q&A 5: Kerala Rivers, Lakes & National Parks',
      subtitle: 'Question → Answer • Kerala Geography Essentials',
      category: 'PSC Q&A Audio',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Question: Which is the longest river in Kerala? Answer: Periyar, with a length of 244 kilometres.',
        'Question: Which is the second longest river in Kerala? Answer: Bharathapuzha, also called Nila.',
        'Question: Which is the largest freshwater lake in Kerala? Answer: Sasthamkotta Lake in Kollam district.',
        'Question: Which is the longest lake in Kerala? Answer: Vembanad Lake.',
        'Question: Which is the highest peak in Kerala? Answer: Anamudi in Idukki district, 2695 metres high.',
        'Question: Where is Silent Valley National Park located? Answer: Palakkad district.',
        'Question: Which National Park is famous for the Nilgiri Tahr? Answer: Eravikulam National Park.',
      ],
    ),
  ];

  bool get _isMobilePlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  bool get _isTtsPlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isWindows);

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    if (_isMobilePlatform) {
      _urlPlayer ??= AudioPlayer();
    }
    if (_isTtsPlatform) {
      try {
        if (!kIsWeb && Platform.isIOS) {
          await _tts.setSharedInstance(true);
          await _tts.setIosAudioCategory(
            IosTextToSpeechAudioCategory.playback,
            [
              IosTextToSpeechAudioCategoryOptions.allowBluetooth,
              IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
              IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
            ],
            IosTextToSpeechAudioMode.spokenAudio,
          );
        }
        await _tts.awaitSpeakCompletion(true);
        await _tts.setVolume(1.0);
        await _tts.setPitch(1.0);
      } catch (e) {
        debugPrint('TTS init warning: $e');
      }
    }

    // Listen to native lock-screen / notification media buttons
    _mediaChannel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'onPlay':
          await resume();
          break;
        case 'onPause':
          await pause();
          break;
        case 'onNext':
          await playNext();
          break;
        case 'onPrevious':
          await playPrevious();
          break;
        case 'onStop':
          await stop();
          break;
      }
    });

    final prefs = await SharedPreferences.getInstance();
    final expiryMs = prefs.getInt(_kAudioPassExpiryKey);
    if (expiryMs != null) {
      _rewardedPassExpiry = DateTime.fromMillisecondsSinceEpoch(expiryMs);
    }
    _refreshPassStatus();
    unawaited(fetchDynamicWeeklyAudioTracks());
  }

  void _refreshPassStatus() {
    final isVip = PocketAdMobService.instance.isUserVipSync();
    final hasPass = _rewardedPassExpiry != null &&
        _rewardedPassExpiry!.isAfter(DateTime.now());
    hasActivePassNotifier.value = isVip || hasPass;
  }

  bool canPlayTrack(PocketAudioTrack track) {
    if (!_isMobilePlatform) return true; // Desktop/Windows testing enabled
    _refreshPassStatus();
    if (track.isFreePreview) return true;
    return hasActivePassNotifier.value;
  }

  Future<void> grantRewardedPass({
    Duration duration = const Duration(minutes: 30),
  }) async {
    _rewardedPassExpiry = DateTime.now().add(duration);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _kAudioPassExpiryKey,
      _rewardedPassExpiry!.millisecondsSinceEpoch,
    );
    _refreshPassStatus();
  }

  List<PocketAudioTrack>? _cachedPscCurriculumTracks;

  List<PocketAudioTrack> _buildPscCurriculumTracks() {
    if (_cachedPscCurriculumTracks != null) {
      return _cachedPscCurriculumTracks!;
    }
    const List<Map<String, dynamic>> pscEnglishTopics = [
      {
        'title': 'Kerala History & Travancore Rulers',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['Who issued the Kundara Proclamation on 11 January 1809?', 'Velu Thampi Dalawa.'],
          ['Who issued the Temple Entry Proclamation on 12 November 1936?', 'Sree Chithira Thirunal Balarama Varma.'],
          ['Which Dewan signed the Temple Entry Proclamation?', 'Sir C P Ramaswami Iyer.'],
          ['Which treaty in 1792 handed Malabar to the British?', 'Treaty of Seringapatam.'],
          ['Who was the volunteer captain of the Guruvayur Satyagraha?', 'A K Gopalan.'],
        ],
      },
      {
        'title': 'Indian National Movement & Freedom Struggle',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['In which year was the Indian National Congress founded?', '1885 in Bombay.'],
          ['Who was the first President of the Indian National Congress?', 'Womesh Chandra Bonnerjee.'],
          ['Who gave the slogan Do or Die during the Quit India Movement?', 'Mahatma Gandhi in 1942.'],
          ['In which year did the Jallianwala Bagh massacre take place?', '13 April 1919.'],
          ['Who founded the Forward Bloc in 1939?', 'Subhas Chandra Bose.'],
        ],
      },
      {
        'title': 'General Science: Human Body & Vitamins',
        'cat': 'PSC Science',
        'qa': [
          ['Which organ produces bile in the human body?', 'Liver.'],
          ['Where is bile stored before digestion?', 'Gall bladder.'],
          ['Deficiency of Vitamin C causes which disease?', 'Scurvy.'],
          ['Deficiency of Vitamin D causes which condition in children?', 'Rickets.'],
          ['What is the normal pH value of human blood?', '7.4.'],
        ],
      },
      {
        'title': 'Physics & Chemistry Basics for PSC',
        'cat': 'PSC Science',
        'qa': [
          ['What is the speed of light in vacuum?', 'Three lakh kilometres per second.'],
          ['Which gas is known as Laughing Gas?', 'Nitrous oxide.'],
          ['Which metal is liquid at room temperature?', 'Mercury.'],
          ['What is the SI unit of Electric Current?', 'Ampere.'],
          ['Which acid is found in lemon and citrus fruits?', 'Citric acid.'],
        ],
      },
      {
        'title': 'Space & ISRO Missions',
        'cat': 'PSC Science',
        'qa': [
          ['Where is the headquarters of ISRO located?', 'Bengaluru.'],
          ['In which year was ISRO established?', '1969.'],
          ['Who is known as the Father of the Indian Space Program?', 'Doctor Vikram Sarabhai.'],
          ['What was the name of the Chandrayaan 3 lander?', 'Vikram, and the rover was Pragyan.'],
          ['What is the name of India’s solar mission?', 'Aditya L1.'],
        ],
      },
      {
        'title': 'PSC English: One-Word Substitutions & Idioms',
        'cat': 'PSC English',
        'qa': [
          ['What is a person who knows many languages called?', 'Polyglot.'],
          ['What is a government by the people called?', 'Democracy.'],
          ['What does the idiom Once in a blue moon mean?', 'Very rarely.'],
          ['What does the idiom Spill the beans mean?', 'Reveal a secret.'],
          ['What is the study of birds called?', 'Ornithology.'],
        ],
      },
      {
        'title': 'PSC English: Passive Voice & Question Tags',
        'cat': 'PSC English',
        'qa': [
          ['What is the question tag for I am late?', 'Aren’t I?'],
          ['What is the question tag for Let us go?', 'Shall we?'],
          ['What is the question tag for Everyone is ready?', 'Aren’t they?'],
          ['Does Hardly or Seldom take a positive or negative question tag?', 'Positive tag, because they are negative words.'],
        ],
      },
      {
        'title': 'PSC Maths: Profit, Loss & Simple Interest',
        'cat': 'PSC Maths',
        'qa': [
          ['What is the formula for Simple Interest?', 'Principal times Rate times Time divided by 100.'],
          ['If Cost Price is 500 and Selling Price is 600, what is the profit percentage?', '20 percent.'],
          ['At what simple interest rate does money double in 10 years?', '10 percent per annum.'],
          ['What is the square root of 625?', '25.'],
        ],
      },
      {
        'title': 'PSC Maths: Trains, Speed & Time',
        'cat': 'PSC Maths',
        'qa': [
          ['What is 72 kilometres per hour in metres per second?', '20 metres per second.'],
          ['What is 15 metres per second in kilometres per hour?', '54 kilometres per hour.'],
          ['When two trains move in opposite directions, how do we find relative speed?', 'Add their speeds.'],
          ['When two trains move in the same direction, how do we find relative speed?', 'Subtract their speeds.'],
        ],
      },
      {
        'title': 'Indian Geography: Rivers, Passes & Peaks',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['Which is the longest river flowing entirely within India?', 'Godavari, also known as Dakshin Ganga.'],
          ['Which river is known as the Sorrow of Bihar?', 'Kosi river.'],
          ['Which is the highest mountain peak in India?', 'Kanchenjunga.'],
          ['Which pass connects Palakkad in Kerala to Coimbatore?', 'Palakkad Gap.'],
        ],
      },
      {
        'title': 'Parliament, President & Panchayati Raj',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['Who is the ex-officio Chairman of the Rajya Sabha?', 'The Vice President of India.'],
          ['Which Constitutional Amendment introduced Panchayati Raj?', '73rd Amendment in 1992.'],
          ['What is the minimum age to become President of India?', '35 years.'],
          ['What is the minimum age to vote in India?', '18 years, lowered by the 61st Amendment.'],
        ],
      },
      {
        'title': 'Malayalam Literature & Pen Names (English Q&A)',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['Who is known by the pen name Uroob?', 'P C Kuttikrishnan.'],
          ['Who is known by the pen name Sanjayan?', 'M R Nair.'],
          ['Who is known as Kerala Panini?', 'A R Rajaraja Varma.'],
          ['Who won the first Jnanpith Award in India?', 'G Sankara Kurup in 1965 for Odakkuzhal.'],
          ['Who is known by the pen name Madhavikutty?', 'Kamala Surayya.'],
        ],
      },
      {
        'title': 'Computer & IT Basics for PSC Exams',
        'cat': 'PSC Science',
        'qa': [
          ['What does C P U stand for?', 'Central Processing Unit.'],
          ['How many bits make one byte?', '8 bits.'],
          ['What does H T T P stand for?', 'Hypertext Transfer Protocol.'],
          ['Which memory is volatile and loses data when power is off?', 'RAM, Random Access Memory.'],
        ],
      },
      {
        'title': 'Kerala Districts, Dams & Wildlife Sanctuaries',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['Which is the largest district in Kerala by area?', 'Idukki, followed by Palakkad.'],
          ['Which is the smallest district in Kerala by area?', 'Alappuzha.'],
          ['Which is the largest arch dam in Asia located in Kerala?', 'Idukki Arch Dam across the Periyar river.'],
          ['Where is the Thattekad Bird Sanctuary located?', 'Ernakulam district, named after Salim Ali.'],
        ],
      },
      {
        'title': 'World Organizations & Headquarters',
        'cat': 'PSC Q&A Audio',
        'qa': [
          ['Where is the headquarters of the United Nations located?', 'New York.'],
          ['Where is the headquarters of the World Health Organization?', 'Geneva, Switzerland.'],
          ['Where is the International Court of Justice located?', 'The Hague, Netherlands.'],
          ['Where is UNESCO headquartered?', 'Paris, France.'],
        ],
      },
    ];

    final List<PocketAudioTrack> list = [];
    for (int i = 0; i < 25; i++) {
      final topic = pscEnglishTopics[i % pscEnglishTopics.length];
      final qaPairs = (topic['qa'] as List<List<String>>);
      final lines = <String>[];
      for (final pair in qaPairs) {
        lines.add('Question, ${pair[0]}');
        lines.add('Answer, ${pair[1]}');
      }
      final num = i + 6;
      list.add(
        PocketAudioTrack(
          id: 'psc_en_qa_$num',
          title: 'PSC Q&A $num: ${topic['title']}',
          subtitle: 'Question → Answer • Indian English',
          category: topic['cat'] as String,
          trackGroup: 'psc',
          languageCode: 'en-IN',
          durationLabel: '4 min',
          isFreePreview: false,
          scriptLines: lines,
        ),
      );
    }
    _cachedPscCurriculumTracks = list;
    return list;
  }

  List<PocketAudioTrack> getAllTracks({String? trackGroup}) {
    final combined = [
      ...builtInTracks,
      ..._buildPscCurriculumTracks(),
      ...dynamicPscTracksNotifier.value,
    ];
    if (trackGroup == null || trackGroup == 'all') return combined;
    return combined.where((t) => t.trackGroup == trackGroup).toList();
  }

  Future<void> fetchDynamicWeeklyAudioTracks() async {
    try {
      final res = await Supabase.instance.client
          .from('psc_weekly_updates')
          .select()
          .order('published_at', ascending: false)
          .limit(5);
      final List<PocketAudioTrack> parsed = [];
      for (final row in (res as List)) {
        final map = Map<String, dynamic>.from(row as Map);
        final id = map['id']?.toString() ?? '';
        final title = map['title']?.toString() ?? 'Weekly PSC Digest';
        final category = map['category']?.toString() ?? 'PSC GK & Weekly';
        final summary = map['summary']?.toString() ?? '';
        final weekLabel = map['week_label']?.toString() ?? 'Latest';
        final audioUrl = map['audio_url']?.toString();
        final lines = summary
            .split(RegExp(r'[\n।.]+'))
            .map((e) => e.trim())
            .where((e) => e.length > 4)
            .toList();
        if (lines.isEmpty && (audioUrl == null || audioUrl.isEmpty)) continue;
        parsed.add(
          PocketAudioTrack(
            id: 'weekly_$id',
            title: '$weekLabel: $title',
            subtitle: '$category • Weekly Audio Update',
            category: 'PSC GK & Weekly',
            trackGroup: 'psc',
            languageCode: 'en-IN',
            durationLabel: 'Weekly',
            isFreePreview: false,
            audioUrl: (audioUrl != null && audioUrl.isNotEmpty) ? audioUrl : null,
            scriptLines: lines.isNotEmpty ? lines : [title],
          ),
        );
      }
      dynamicPscTracksNotifier.value = parsed;
    } catch (_) {
      // Table may not exist yet on older schemas — built-in library continues working seamlessly.
    }
  }

  Future<void> playTrack(
    PocketAudioTrack track, {
    List<PocketAudioTrack>? playlist,
    int startLine = 0,
  }) async {
    await init();
    if (playlist != null && playlist.isNotEmpty) {
      _activePlaylist = playlist;
    }

    _playSessionToken++;
    final token = _playSessionToken;

    try {
      await _tts.stop();
    } catch (_) {}
    try {
      await _urlPlayer?.stop();
    } catch (_) {}

    currentTrackNotifier.value = track;
    currentLineIndexNotifier.value = startLine;
    isPlayingNotifier.value = true;

    await _updateNativeMediaNotification(track: track, isPlaying: true);

    if (track.audioUrl != null &&
        track.audioUrl!.isNotEmpty &&
        _urlPlayer != null) {
      try {
        await _urlPlayer!.setUrl(track.audioUrl!);
        await _urlPlayer!.setSpeed(playbackSpeedNotifier.value);
        unawaited(_urlPlayer!.play());
        _urlPlayer!.playerStateStream.listen((state) {
          if (token != _playSessionToken) return;
          if (state.processingState == ProcessingState.completed) {
            unawaited(playNext());
          }
        });
        return;
      } catch (e) {
        debugPrint('Audio URL playback failed, falling back to TTS: $e');
      }
    }

    unawaited(_runTtsLoop(track, token, startLine));
  }

  Future<void> _runTtsLoop(
    PocketAudioTrack track,
    int token,
    int startLine,
  ) async {
    try {
      List<String> linesToSpeak = track.scriptLines;
      String activeLang = track.languageCode;

      if (track.languageCode.startsWith('ml')) {
        bool mlAvailable = false;
        try {
          mlAvailable = (await _tts.isLanguageAvailable('ml-IN')) == true;
        } catch (_) {
          mlAvailable = false;
        }
        if (mlAvailable) {
          await _tts.setLanguage('ml-IN');
        } else {
          // iOS & devices without native Malayalam TTS voice:
          // Never pass Malayalam Unicode to English TTS (which reads "dot dot");
          // switch cleanly to Indian English (en-IN) fallback lines!
          activeLang = 'en-IN';
          await _tts.setLanguage('en-IN');
          if (track.fallbackEnglishLines != null &&
              track.fallbackEnglishLines!.isNotEmpty) {
            linesToSpeak = track.fallbackEnglishLines!;
          } else {
            linesToSpeak = track.scriptLines
                .map((s) => s.replaceAll(RegExp(r'[\u0D00-\u0D7F]+'), ' ').trim())
                .where((s) => s.length > 3)
                .toList();
            if (linesToSpeak.isEmpty) {
              linesToSpeak = [
                '${track.title}. Listen to this topic in English or upload an MP3 audio track in Admin.'
              ];
            }
          }
        }
      } else if (track.languageCode.startsWith('ar') &&
          await ArabicTtsText.prepare(_tts)) {
        // Real Arabic voice available (iOS or Android): speak ONLY the Arabic script.
        final arabicLines = linesToSpeak
            .map(ArabicTtsText.pure)
            .where((l) => l.isNotEmpty)
            .toList();
        if (arabicLines.isNotEmpty) linesToSpeak = arabicLines;
      } else if (track.languageCode.startsWith('ar') &&
          !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.iOS &&
          track.fallbackEnglishLines != null &&
          track.fallbackEnglishLines!.isNotEmpty) {
        // On iOS, read Arabic phonetic/transliterated lines clearly with en-IN voice
        activeLang = 'en-IN';
        await _tts.setLanguage('en-IN');
        linesToSpeak = track.fallbackEnglishLines!;
      } else {
        try {
          await _tts.setLanguage(activeLang);
        } catch (_) {
          await _tts.setLanguage('en-US');
        }
      }
      // Calm, slow pace (~0.35 for Aranglish on iOS, ~0.40 for others)
      final baseRate = (track.languageCode.startsWith('ar') &&
              !kIsWeb &&
              defaultTargetPlatform == TargetPlatform.iOS)
          ? 0.35
          : 0.40;
      final rate = (baseRate * playbackSpeedNotifier.value).clamp(0.24, 0.78);
      await _tts.setSpeechRate(rate);

      for (int i = startLine; i < linesToSpeak.length; i++) {
        if (token != _playSessionToken || !isPlayingNotifier.value) {
          return;
        }
        currentLineIndexNotifier.value = i;
        final cleanLine = linesToSpeak[i]
            .replaceAll(RegExp(r'[\u0D00-\u0D7F]+'), ' ')
            .replaceAllMapped(
              RegExp(r'(\d+)\.(\d+)'),
              (m) => '${m.group(1)} point ${m.group(2)}',
            )
            .replaceAll(RegExp(r'[.:;—–"()\[\]•*#!?]+'), ' ')
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();
        if (cleanLine.isNotEmpty) {
          await _tts.speak(cleanLine);
        }
        if (token != _playSessionToken || !isPlayingNotifier.value) {
          return;
        }
        await Future.delayed(const Duration(milliseconds: 550));
      }

      if (token == _playSessionToken && isPlayingNotifier.value) {
        await playNext();
      }
    } catch (e) {
      debugPrint('TTS loop error: $e');
    }
  }

  Future<void> pause() async {
    _playSessionToken++;
    isPlayingNotifier.value = false;
    try {
      await _tts.stop();
    } catch (_) {}
    try {
      await _urlPlayer?.pause();
    } catch (_) {}
    final track = currentTrackNotifier.value;
    if (track != null) {
      await _updateNativeMediaNotification(track: track, isPlaying: false);
    }
  }

  Future<void> resume() async {
    final track = currentTrackNotifier.value;
    if (track == null) return;
    if (track.audioUrl != null &&
        track.audioUrl!.isNotEmpty &&
        _urlPlayer != null) {
      isPlayingNotifier.value = true;
      await _updateNativeMediaNotification(track: track, isPlaying: true);
      await _urlPlayer!.play();
      return;
    }
    await playTrack(
      track,
      playlist: _activePlaylist,
      startLine: currentLineIndexNotifier.value,
    );
  }

  Future<void> togglePlayPause() async {
    if (isPlayingNotifier.value) {
      await pause();
    } else {
      await resume();
    }
  }

  Future<void> setSpeed(double speed) async {
    playbackSpeedNotifier.value = speed;
    if (_urlPlayer?.playing == true) {
      await _urlPlayer!.setSpeed(speed);
    } else if (isPlayingNotifier.value && currentTrackNotifier.value != null) {
      await playTrack(
        currentTrackNotifier.value!,
        playlist: _activePlaylist,
        startLine: currentLineIndexNotifier.value,
      );
    }
  }

  Future<void> playNext() async {
    final current = currentTrackNotifier.value;
    if (current == null || _activePlaylist.isEmpty) return;
    final idx = _activePlaylist.indexWhere((t) => t.id == current.id);
    final nextIdx = idx < 0 ? 0 : (idx + 1) % _activePlaylist.length;
    final candidate = _activePlaylist[nextIdx];
    if (!canPlayTrack(candidate)) {
      await pause();
      return;
    }
    await playTrack(candidate, playlist: _activePlaylist);
  }

  Future<void> playPrevious() async {
    final current = currentTrackNotifier.value;
    if (current == null || _activePlaylist.isEmpty) return;
    final idx = _activePlaylist.indexWhere((t) => t.id == current.id);
    final prevIdx = idx <= 0 ? _activePlaylist.length - 1 : idx - 1;
    final candidate = _activePlaylist[prevIdx];
    if (!canPlayTrack(candidate)) {
      await pause();
      return;
    }
    await playTrack(candidate, playlist: _activePlaylist);
  }

  Future<void> stop() async {
    _playSessionToken++;
    isPlayingNotifier.value = false;
    currentTrackNotifier.value = null;
    currentLineIndexNotifier.value = 0;
    try {
      await _tts.stop();
    } catch (_) {}
    try {
      await _urlPlayer?.stop();
    } catch (_) {}
    try {
      await _mediaChannel.invokeMethod('stopMediaNotification');
    } catch (_) {}
  }

  Future<void> _updateNativeMediaNotification({
    required PocketAudioTrack track,
    required bool isPlaying,
  }) async {
    if (!_isMobilePlatform) return;
    try {
      await _mediaChannel.invokeMethod('updateMediaState', {
        'title': track.title,
        'artist': 'PoketMates • ${track.category}',
        'isPlaying': isPlaying,
      });
    } catch (_) {
      // Safe fallback on web/desktop or before native channel attaches
    }
  }
}
