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
    // ── ENGLISH AUDIO LIBRARY ────────────────────────────────────────────────
    PocketAudioTrack(
      id: 'en_talk_1',
      title: "Let's Talk English: Morning & Coffee Small Talk",
      subtitle: 'Natural spoken dialogues & warm greetings',
      category: "Let's Talk English",
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: true,
      scriptLines: [
        "Welcome to PoketMates Audio Learning. Let's talk English naturally.",
        'Imagine meeting a colleague in the morning. Instead of just saying hello, try: Good morning! How is your day starting off?',
        'If someone asks how you are, a warm natural reply is: Doing great, thanks for asking! Just grabbing a quick coffee before we dive in.',
        'Notice how relaxed and friendly that sounds. Let us practice another one.',
        'When you want to politely excuse yourself from a chat, say: I had better get back to my desk, catch you in a bit!',
        'Repeat that in your mind while you listen: I had better get back to my desk, catch you in a bit!',
        'When thanking someone for small help, try: I really appreciate you stepping in, that saved me a lot of time.',
        'Great job! Keep listening and let English flow naturally into your daily thinking.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_talk_2',
      title: "Let's Talk English: Office & Interview Confidence",
      subtitle: 'Smart phrases for meetings & self-introduction',
      category: "Let's Talk English",
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '5 min',
      isFreePreview: true,
      scriptLines: [
        "Let's practice confident workplace English for interviews and team calls.",
        'When asked to introduce yourself, start strong: I am a quick learner who enjoys solving real problems and collaborating with teams.',
        'If you need a moment to think before answering, say: That is a great question. Let me take a second to organize my thoughts.',
        'In a meeting, when you agree with someone, say: I completely agree with that point, and I would like to add one idea.',
        'When you disagree politely, never say you are wrong. Instead say: I see where you are coming from, however, we could also look at it another way.',
        'And when wrapping up an interview: Thank you so much for your time today. I am genuinely excited about this opportunity.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_1',
      title: 'English Story: The Midnight Train to Kochi',
      subtitle: 'Immersive short story for effortless listening',
      category: 'English Stories',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'Welcome to PoketMates English Stories. Relax, put your headphones on, and picture the scene.',
        'Rain tapped gently against the glass window of the midnight train. Arjun checked his watch and took a slow sip of hot tea.',
        'Across from him sat an elderly traveler carrying a worn leather notebook and a bright brass compass.',
        'Excuse me, the old man smiled, do you know why people love night trains? Because the world slows down long enough for us to hear our own thoughts.',
        'Arjun smiled back. He had been rushing all year, chasing deadlines, forgetting why he started his journey in the first place.',
        'By the time the train reached Ernakulam at dawn, the rain had cleared, and Arjun felt calmer and more focused than he had in months.',
        'Key takeaway phrase from this story: Slow down long enough to hear your own thoughts.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_2',
      title: 'English Story: The Patient Bamboo Farmer',
      subtitle: 'Listening comprehension & everyday vocabulary',
      category: 'English Stories',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'In a quiet village surrounded by mist, a young farmer planted bamboo seeds and watered them faithfully every morning.',
        'Months passed, and nothing broke through the soil. Neighbors laughed and told him he was wasting his effort.',
        'Yet the farmer remained persistent. Underneath the surface, invisible roots were spreading deep and wide.',
        'In the fifth year, the bamboo suddenly shot up sixty feet in just six weeks.',
        'Remember this English word: Persistent. It means continuing firmly even when results take time.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_vocab_1',
      title: 'Daily Spoken Phrases: 10 High-Impact Expressions',
      subtitle: 'Listen & absorb idioms used by fluent speakers',
      category: 'Vocab & Phrases',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Phrase one: Break the ice. Meaning: to make people feel comfortable at the start of a conversation.',
        'Phrase two: Call it a day. Meaning: to stop working for the rest of the day. Example: We finished the report, let us call it a day.',
        'Phrase three: On the same page. Meaning: everyone agrees and understands the plan.',
        'Phrase four: Piece of cake. Meaning: something very easy to do.',
        'Phrase five: Keep an eye on. Meaning: to watch carefully. Example: Could you keep an eye on my bag for a minute?',
        'Phrase six: Hit the nail on the head. Meaning: to describe a problem or solution with exact accuracy.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_talk_3',
      title: "Let's Talk English: Travel, Airport & Hotel Check-in",
      subtitle: 'Confident real-world travel conversations',
      category: "Let's Talk English",
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Welcome to travel English! At the airport counter, say: Good morning, could I have a window seat if one is available?',
        'At hotel check-in: Hi, I have a reservation under my name for two nights.',
        'If you need directions politely: Excuse me, could you point me toward the nearest metro station?',
        'At a restaurant: Could we see the menu please? And what do you recommend today?',
      ],
    ),
    PocketAudioTrack(
      id: 'en_talk_4',
      title: "Let's Talk English: Phone Calls & Polite Requests",
      subtitle: 'Speak clearly on phone calls without hesitation',
      category: "Let's Talk English",
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Starting a polite phone call: Hi, this is Rahul calling from Kochi. Is this a good time to talk for two minutes?',
        'If the audio is unclear: Sorry, your voice is breaking up a bit. Could you repeat that please?',
        'Ending warmly: Thanks for the update! Have a wonderful rest of your day.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_3',
      title: 'English Story: The Lost Umbrella in London',
      subtitle: 'Natural British-style storytelling for ear training',
      category: 'English Stories',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'On a breezy Tuesday evening in London, Maya left her bright yellow umbrella on a red double-decker bus.',
        'The next morning, a cheerful baker found it, noticed her handwritten phone number on the handle, and invited her for a warm croissant.',
        'Sometimes, Maya realized, losing something small leads to meeting someone kind.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_4',
      title: 'English Story: Two Wolves Inside Us',
      subtitle: 'Short motivational English story with key words',
      category: 'English Stories',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'An old grandfather told his grandson: Inside every person, two wolves are fighting. One is anger and fear; the other is kindness and courage.',
        'The boy asked: Which wolf wins? The grandfather smiled and replied: The one you feed.',
        'Key word: Courage — the ability to do something even when you feel afraid.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_story_5',
      title: 'English Story: The Lighthouse Keeper',
      subtitle: 'Calm evening listening for vocabulary retention',
      category: 'English Stories',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Every night for thirty years, Thomas climbed ninety stone steps to light the coastal lantern.',
        'Even when storms rattled the glass, he never skipped a single evening because ships far out at sea trusted that steady beam.',
        'Consistency is quiet, he often said, yet it guides people safely home.',
      ],
    ),
    PocketAudioTrack(
      id: 'en_vocab_2',
      title: 'Workplace Power Verbs: 8 Words That Sound Fluent',
      subtitle: 'Upgrade basic verbs to professional English',
      category: 'Vocab & Phrases',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Instead of saying "make better", say "improve" or "enhance".',
        'Instead of saying "find out", say "discover" or "verify".',
        'Instead of saying "help", say "assist" or "support".',
        'Instead of saying "tell", say "inform" or "update".',
      ],
    ),
    PocketAudioTrack(
      id: 'en_vocab_3',
      title: 'Daily Conversation Starters: Never Run Out of Words',
      subtitle: 'Easy open-ended questions for natural chats',
      category: 'Vocab & Phrases',
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'Starter one: What has been the highlight of your week so far?',
        'Starter two: Have you watched or read anything interesting lately?',
        'Starter three: How did you get into your line of work?',
      ],
    ),
    PocketAudioTrack(
      id: 'en_talk_5',
      title: "Let's Talk English: Shopping, Bargaining & Cafes",
      subtitle: 'Everyday polite English for outings',
      category: "Let's Talk English",
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '4 min',
      isFreePreview: false,
      scriptLines: [
        'At a store: Excuse me, do you have this shirt in a medium size?',
        'Checking price politely: Could you let me know how much this comes to after the discount?',
        'At a cafe: Can I get an iced coffee with less sugar, please?',
      ],
    ),
    PocketAudioTrack(
      id: 'en_talk_6',
      title: "Let's Talk English: Thinking in English (5-Min Drill)",
      subtitle: 'Train your brain to form English sentences directly',
      category: "Let's Talk English",
      trackGroup: 'english',
      languageCode: 'en-US',
      durationLabel: '5 min',
      isFreePreview: false,
      scriptLines: [
        'Look around your room and name five things in English right now.',
        'Now describe what you are doing using present continuous: I am listening to PoketMates while relaxing.',
        'Do this for two minutes every morning and your speaking speed will double.',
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

      final lines = <String>[
        'പോക്കറ്റ് മേറ്റ്സ് പിഎസ്‌സി ഹിയറിംഗ്: $topicTitle.',
      ];
      for (final item in [...storyItems, ...pyqItems, ...mathsItems]) {
        if (item.factMl.trim().isNotEmpty) {
          lines.add(item.factMl.trim());
        }
        if (item.prompt.trim().isNotEmpty && item.answer.trim().isNotEmpty) {
          lines.add('${item.prompt.trim()} ഉത്തരം: ${item.answer.trim()}.');
        }
        if (item.tipMl.trim().isNotEmpty) {
          lines.add('ടിപ്പ്: ${item.tipMl.trim()}');
        }
      }
      if (lines.length <= 1) continue;
      list.add(
        PocketAudioTrack(
          id: 'psc_cur_$day',
          title: 'PSC Capsule $day: $topicTitle',
          subtitle: 'Story + PYQ Audio + Maths Shortcuts',
          category: day % 3 == 0 ? 'PSC Maths' : 'PSC Rapid Audio',
          trackGroup: 'psc',
          languageCode: 'ml-IN',
          durationLabel: '5 min',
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
      if (_isMobilePlatform) {
        await _tts.setLanguage(track.languageCode);
      } else if (Platform.isWindows) {
        // Windows SAPI reliably supports en-US; Malayalam falls back cleanly to default voice
        try {
          await _tts.setLanguage(
            track.languageCode.startsWith('ml') ? 'en-US' : track.languageCode,
          );
        } catch (_) {}
      }
      // Map playbackSpeed (0.8 - 1.5) to flutter_tts speechRate (~0.42 - 0.72)
      final rate = (0.48 * playbackSpeedNotifier.value).clamp(0.32, 0.85);
      await _tts.setSpeechRate(rate);

      for (int i = startLine; i < track.scriptLines.length; i++) {
        if (token != _playSessionToken || !isPlayingNotifier.value) {
          return;
        }
        currentLineIndexNotifier.value = i;
        await _tts.speak(track.scriptLines[i]);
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
