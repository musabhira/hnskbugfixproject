import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_90day_curriculum_data.dart';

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

    // ── PSC AUDIO LIBRARY (MALAYALAM + ENGLISH + MATHS + GK) ─────────────────
    PocketAudioTrack(
      id: 'psc_ml_1',
      title: 'മലയാളം: സന്ധിയും സമാസവും (Quick Audio Revision)',
      subtitle: 'PSC മലയാളം വ്യാകരണം — കേട്ടു പഠിക്കാം',
      category: 'PSC മലയാളം',
      trackGroup: 'psc',
      languageCode: 'ml-IN',
      durationLabel: '4 min',
      isFreePreview: true,
      scriptLines: [
        'പോക്കറ്റ് മേറ്റ്സ് പിഎസ്‌സി ഓഡിയോ ക്ലാസ്സിലേക്ക് സ്വാഗതം. ഇന്ന് മലയാളം വ്യാകരണത്തിലെ പ്രധാന ഭാഗമായ സന്ധി ശ്രദ്ധിക്കാം.',
        'രണ്ട് വർണ്ണങ്ങൾ തമ്മിൽ ചേരുമ്പോൾ ഉണ്ടാകുന്ന മാറ്റമാണ് സന്ധി. മലയാളത്തിൽ പ്രധാനമായും നാല് സന്ധികൾ ഉണ്ട്: ലോപസന്ധി, ആഗമസന്ധി, ആദേശസന്ധി, ദ്വിത്വസന്ധി.',
        'ഒന്ന്: ലോപസന്ധി. ഒരു വർണ്ണം ലോപിച്ചു പോകുന്നത്. ഉദാഹരണം: തണുപ്പ് അധികം ഉണ്ട് എന്നത് തണുപ്പുണ്ട് എന്നാകുന്നു.',
        'രണ്ട്: ആഗമസന്ധി. പുതിയ ഒരു വർണ്ണം ഇടയ്ക്ക് വന്നു ചേരുന്നത്. ഉദാഹരണം: തിരു അധികം ഓണം, തിരുവോണം. ഇവിടെ വ എന്ന വർണ്ണം ആഗമിച്ചു.',
        'മൂന്ന്: ആദേശസന്ധി. ഒരു വർണ്ണത്തിന് പകരം മറ്റൊരു വർണ്ണം വരുന്നത്. ഉദാഹരണം: വിൺ അധികം തലം, വിണ്ടലം.',
        'നാല്: ദ്വിത്വസന്ധി. ഒരു വ്യഞ്ജനം ഇരട്ടിക്കുന്നത്. ഉദാഹരണം: പച്ച അധികം കല്ല്, പച്ചക്കല്ല്.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_ml_2',
      title: 'മലയാളം: പ്രധാന കവികളും തൂലികാനാമങ്ങളും',
      subtitle: 'ആവർത്തിച്ചു ചോദിക്കുന്ന PSC ചോദ്യങ്ങൾ',
      category: 'PSC മലയാളം',
      trackGroup: 'psc',
      languageCode: 'ml-IN',
      durationLabel: '4 min',
      isFreePreview: true,
      scriptLines: [
        'പിഎസ്‌സി മലയാളം സാഹിത്യത്തിലെ പ്രധാന തൂലികാനാമങ്ങൾ ശ്രദ്ധിക്കാം.',
        'സഞ്ജയൻ എന്ന തൂലികാനാമത്തിൽ അറിയപ്പെടുന്നത് എം ആർ നായർ ആണ്.',
        'ഉറൂബ് എന്നത് പി സി കുട്ടികൃഷ്ണന്റെ തൂലികാനാമമാണ്.',
        'വിലാസിനി എന്നറിയപ്പെടുന്നത് എം കെ മേനോൻ ആണ്.',
        'മാധവിക്കുട്ടി എന്നത് കമല സുരയ്യയുടെ തൂലികാനാമമാണ്. ആമി എന്ന പേരിലും അറിയപ്പെടുന്നു.',
        'കേരള കാളിദാസൻ എന്നറിയപ്പെടുന്നത് കേരളവർമ്മ വലിയകോയിത്തമ്പുരാൻ ആണ്.',
        'കേരള പാണിനി എന്നറിയപ്പെടുന്നത് എ ആർ രാജരാജവർമ്മ ആണ്.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_en_1',
      title: 'PSC English: Prepositions & Phrasal Verbs',
      subtitle: 'LDC / LGS പരീക്ഷകളിൽ സ്ഥിരമായി വരുന്നവ',
      category: 'PSC English',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Welcome to PSC English Audio Capsule. Listen carefully to these high-frequency preposition rules.',
        'Rule one: Prefer is always followed by TO, never THAN. Example: I prefer tea to coffee.',
        'Rule two: Senior, Junior, Superior, and Inferior are followed by TO. Example: He is senior to me.',
        'Rule three: Congratulate is followed by ON. Example: She congratulated me on my success.',
        'Rule four: Phrasal verb Put off means postpone. Put out means extinguish a fire.',
        'Rule five: Call off means cancel. Example: The match was called off due to rain.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_maths_1',
      title: 'PSC Maths: Percentage & Time-Work Mental Tricks',
      subtitle: 'പേനയും പേപ്പറും ഇല്ലാതെ കേട്ടു പഠിക്കാവുന്ന ഷോർട്ട്കട്ടുകൾ',
      category: 'PSC Maths',
      trackGroup: 'psc',
      languageCode: 'en-IN',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Let us revise three fast PSC Maths mental shortcuts you can remember while listening.',
        'Shortcut one: Percentage swap rule. X percent of Y is always equal to Y percent of X. So 24 percent of 50 is the same as 50 percent of 24, which is 12!',
        'Shortcut two: Time and Work two-person formula. If A finishes a work in X days and B in Y days, together they take X times Y divided by X plus Y days.',
        'Example: A takes 10 days, B takes 15 days. 10 times 15 is 150, divided by 10 plus 15 which is 25. Answer is 6 days!',
        'Shortcut three: Average of consecutive odd numbers starting from 1 is always equal to the count of numbers. Average of first 15 odd numbers is simply 15.',
      ],
    ),
    PocketAudioTrack(
      id: 'psc_gk_1',
      title: 'കേരള നവോത്ഥാനവും ഭരണഘടനയും (Top PSC Facts)',
      subtitle: 'LGS / LDC / Degree Prelims Rapid Audio',
      category: 'PSC GK & Weekly',
      trackGroup: 'psc',
      languageCode: 'ml-IN',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'ഇന്ത്യൻ ഭരണഘടനയിലെ പ്രധാന ആർട്ടിക്കിളുകളും കേരള നവോത്ഥാന വസ്തുതകളും ശ്രദ്ധിക്കാം.',
        'ഭരണഘടനയുടെ ആത്മാവ് എന്ന് ഡോക്ടർ ബി ആർ അംബേദ്കർ വിശേഷിപ്പിച്ചത് ആർട്ടിക്കിൾ 32 ആണ്.',
        'അയിത്തം നിരോധിക്കുന്ന ഭരണഘടനാ അനുച്ഛേദം ആർട്ടിക്കിൾ 17 ആണ്.',
        'വിദ്യാഭ്യാസ അവകാശം മൗലികാവകാശമാക്കിയത് 86-ാം ഭേദഗതിയിലൂടെ ആർട്ടിക്കിൾ 21 എ പ്രകാരമാണ്.',
        'സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത് അയ്യങ്കാളി 1907-ലാണ്.',
        'ആത്മവിദ്യാസംഘം സ്ഥാപിച്ചത് വാഗ്ഭടാനന്ദൻ ആണ്.',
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
    final List<PocketAudioTrack> list = [];
    for (int day = 1; day <= 25; day++) {
      final topicTitle = Psc90DayCurriculumData.getDayTitle(day);
      final storyItems =
          Psc90DayCurriculumData.getItemsForStep(day, PscStepMode.conceptStory);
      final pyqItems =
          Psc90DayCurriculumData.getItemsForStep(day, PscStepMode.pyqAudio);
      final mathsItems =
          Psc90DayCurriculumData.getItemsForStep(day, PscStepMode.mathsSprint);

      final lines = <String>[];
      final enLines = <String>[];
      for (final item in [...storyItems, ...pyqItems, ...mathsItems]) {
        if (item.prompt.trim().isNotEmpty && item.answer.trim().isNotEmpty) {
          lines.add('ചോദ്യം: ${item.prompt.trim()}');
          lines.add('ഉത്തരം: ${item.answer.trim()}.');
          enLines.add('Question on ${item.title}: ${item.prompt.trim()}');
          enLines.add('Answer: ${item.answer.trim()}.');
        }
      }
      if (lines.isEmpty) continue;
      list.add(
        PocketAudioTrack(
          id: 'psc_cur_$day',
          title: 'PSC Q&A $day: $topicTitle',
          subtitle: 'ചോദ്യം & ഉത്തരം (Question → Answer Audio)',
          category: day % 3 == 0 ? 'PSC Maths' : 'PSC Q&A Audio',
          trackGroup: 'psc',
          languageCode: 'ml-IN',
          durationLabel: '4 min',
          isFreePreview: false,
          scriptLines: lines,
          fallbackEnglishLines: [
            'PSC Revision Capsule $day: $topicTitle.',
            ...enLines.map((e) => e.replaceAll(RegExp(r'[\u0D00-\u0D7F]+'), '').trim()).where((e) => e.length > 6),
          ],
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
            languageCode: 'ml-IN',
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
      } else {
        try {
          await _tts.setLanguage(activeLang);
        } catch (_) {
          await _tts.setLanguage('en-US');
        }
      }
      // Calm, slow Indian English / Malayalam pace (~0.40 at 1.0x)
      final rate = (0.40 * playbackSpeedNotifier.value).clamp(0.28, 0.78);
      await _tts.setSpeechRate(rate);

      for (int i = startLine; i < linesToSpeak.length; i++) {
        if (token != _playSessionToken || !isPlayingNotifier.value) {
          return;
        }
        currentLineIndexNotifier.value = i;
        final cleanLine = linesToSpeak[i]
            .replaceAll(RegExp(r'\.{2,}|_+|[•*#]+'), ' ')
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
