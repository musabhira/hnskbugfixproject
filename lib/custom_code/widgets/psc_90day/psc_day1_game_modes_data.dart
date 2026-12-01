// Interactive Game Mode Data for PSC Day 1 Signature Experience
// Supports: Kerala Map Pinning, Timeline Chronology, Statement Trap Fixer,
// and RPG Historical Boss Encounters.
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';

enum PscDay1GameType {
  mapPinning, // Chapters 1–3: Flame Kerala Map Pinning
  timelineOrder, // Chapters 4–8: Historical Timeline Chronology
  statementTrap, // Chapters 9–13: Tap-the-Trap-Word PSC Statement Fixer
  rpgBossDuel, // Chapters 14–18: RPG Time-Travel Encounter + 60s Boss Duel
}

class PscMapPinItem {
  final String landmarkMl;
  final String districtMl;
  final double mapX; // 0.0 (west) to 1.0 (east) on Kerala map canvas
  final double mapY; // 0.0 (north) to 1.0 (south) on Kerala map canvas
  final String hintMl;

  const PscMapPinItem({
    required this.landmarkMl,
    required this.districtMl,
    required this.mapX,
    required this.mapY,
    required this.hintMl,
  });
}

class PscTimelineEvent {
  final String labelMl;
  final int year;
  final String detailMl;

  const PscTimelineEvent({
    required this.labelMl,
    required this.year,
    required this.detailMl,
  });
}

class PscStatementTrapItem {
  final List<String> segments;
  final int trapIndex;
  final List<String> fixOptions;
  final int correctFixIndex;
  final String explanationMl;

  const PscStatementTrapItem({
    required this.segments,
    required this.trapIndex,
    required this.fixOptions,
    required this.correctFixIndex,
    required this.explanationMl,
  });
}

class PscRpgEncounter {
  final String heroNameMl;
  final String heroEmoji;
  final String quoteMl;
  final String challengePromptMl;

  const PscRpgEncounter({
    required this.heroNameMl,
    required this.heroEmoji,
    required this.quoteMl,
    required this.challengePromptMl,
  });
}

class PscDay1GameModesData {
  static PscDay1GameType getGameType(int chapter) {
    if (chapter <= 3) return PscDay1GameType.mapPinning;
    if (chapter <= 8) return PscDay1GameType.timelineOrder;
    if (chapter <= 13) return PscDay1GameType.statementTrap;
    return PscDay1GameType.rpgBossDuel;
  }

  static String getModeBadgeMl(PscDay1GameType type) {
    switch (type) {
      case PscDay1GameType.mapPinning:
        return '🗺️ കേരള മാപ്പ് പിൻ ഗെയിം';
      case PscDay1GameType.timelineOrder:
        return '⏳ കാലഗണന പസിൽ';
      case PscDay1GameType.statementTrap:
        return '🕵️ പ്രസ്താവനയിലെ തെറ്റ് തിരുത്തുക';
      case PscDay1GameType.rpgBossDuel:
        return '⚔️ RPG ടൈം-ട്രാവൽ ബോസ് യുദ്ധം';
    }
  }

  static List<PscMapPinItem> getMapPins(int chapter) {
    switch (chapter) {
      case 1:
        return const [
          PscMapPinItem(
            landmarkMl: 'എടക്കൽ ഗുഹകൾ (Edakkal Caves)',
            districtMl: 'വയനാട്',
            mapX: 0.42,
            mapY: 0.24,
            hintMl: '1890-ൽ ഫ്രെഡ് ഫോസെറ്റ് കണ്ടെത്തിയ ശിലായുഗ ഗുഹകൾ',
          ),
          PscMapPinItem(
            landmarkMl: 'മറയൂർ മുനിയറകൾ (Dolmens)',
            districtMl: 'ഇടുക്കി',
            mapX: 0.68,
            mapY: 0.62,
            hintMl: 'മഹാശിലായുഗ കല്ലറകൾക്ക് പ്രശസ്തം',
          ),
          PscMapPinItem(
            landmarkMl: 'അരിയന്നൂർ കുടക്കല്ലുകൾ',
            districtMl: 'തൃശൂർ',
            mapX: 0.46,
            mapY: 0.48,
            hintMl: 'പ്രശസ്തമായ Umbrella Stones സ്ഥിതി ചെയ്യുന്ന ജില്ല',
          ),
        ];
      case 2:
        return const [
          PscMapPinItem(
            landmarkMl: 'പുരാതന മുസിരിസ് / പട്ടണം',
            districtMl: 'എറണാകുളം',
            mapX: 0.44,
            mapY: 0.56,
            hintMl: 'റോമാക്കാരുമായി കുരുമുളക് വ്യാപാരം നടന്ന തുറമുഖം',
          ),
          PscMapPinItem(
            landmarkMl: 'തിരുവഞ്ചിക്കുളം (വഞ്ചി)',
            districtMl: 'തൃശൂർ',
            mapX: 0.45,
            mapY: 0.50,
            hintMl: 'ഒന്നാം ചേര സാമ്രാജ്യത്തിന്റെ ആസ്ഥാനം',
          ),
          PscMapPinItem(
            landmarkMl: 'കാഞ്ഞിരപ്പുഴ ശിലായുഗ കേന്ദ്രം',
            districtMl: 'പാലക്കാട്',
            mapX: 0.60,
            mapY: 0.42,
            hintMl: 'പ്രാചീന ശിലായുഗ അവശിഷ്ടങ്ങൾ ആദ്യം കണ്ടെത്തിയ ജില്ല',
          ),
        ];
      default:
        return const [
          PscMapPinItem(
            landmarkMl: 'മഹോദയപുരം (കൊടുങ്ങല്ലൂർ)',
            districtMl: 'തൃശൂർ',
            mapX: 0.44,
            mapY: 0.51,
            hintMl: 'രണ്ടാം ചേര സാമ്രാജ്യത്തിന്റെ തലസ്ഥാനം',
          ),
          PscMapPinItem(
            landmarkMl: 'തരിസാപ്പള്ളി ചെപ്പേട് (AD 849)',
            districtMl: 'കൊല്ലം',
            mapX: 0.52,
            mapY: 0.80,
            hintMl: 'അയ്യനടികൾ തിരുവടികൾ നൽകിയ ശാസനം',
          ),
          PscMapPinItem(
            landmarkMl: 'വാഴപ്പള്ളി ശാസനം (AD 830)',
            districtMl: 'കോട്ടയം',
            mapX: 0.54,
            mapY: 0.68,
            hintMl: 'കേരളത്തിലെ ഏറ്റവും പഴക്കമുള്ള ലഭ്യമായ ലിഖിതം',
          ),
        ];
    }
  }

  static List<PscTimelineEvent> getTimelineEvents(int chapter) {
    switch (chapter) {
      case 4:
        return const [
          PscTimelineEvent(labelMl: 'അറബ് സഞ്ചാരി സുലൈമാൻ', year: 851, detailMl: 'കേരളത്തെക്കുറിച്ച് എഴുതിയ ആദ്യകാല അറബ് സഞ്ചാരി'),
          PscTimelineEvent(labelMl: 'മാർക്കോ പോളോ കൊല്ലത്ത്', year: 1292, detailMl: 'കൊല്ലത്തെ "കോയിലം" എന്ന് വിളിച്ചു'),
          PscTimelineEvent(labelMl: 'അബ്ദുൾ റസാഖ് കോഴിക്കോട്', year: 1442, detailMl: 'സാമൂതിരിയുടെ സദസ്സ് സന്ദർശിച്ചു'),
          PscTimelineEvent(labelMl: 'വാസ്കോ ഡ ഗാമ കാപ്പാട്', year: 1498, detailMl: 'മെയ് 20-ന് സാവോ ഗബ്രിയേലിൽ എത്തി'),
        ];
      case 5:
        return const [
          PscTimelineEvent(labelMl: 'രവിവർമ്മ കുലശേഖരൻ', year: 1299, detailMl: 'വേണാടിനെ കാഞ്ചിപുരം വരെ വ്യാപിപ്പിച്ചു'),
          PscTimelineEvent(labelMl: 'ശക്തൻ തമ്പുരാന്റെ ഭരണം', year: 1790, detailMl: 'തൃശൂർ നഗരവും പൂരവും ആരംഭിച്ചു'),
          PscTimelineEvent(labelMl: 'തിരുവിതാംകൂർ-കൊച്ചി ലയനം', year: 1949, detailMl: 'ജൂലൈ 1-ന് തിരു-കൊച്ചി രൂപീകരണം'),
          PscTimelineEvent(labelMl: 'ഐക്യകേരളം പിറവി', year: 1956, detailMl: 'നവംബർ 1-ന് കേരള സംസ്ഥാനം രൂപീകൃതമായി'),
        ];
      case 6:
        return const [
          PscTimelineEvent(labelMl: 'വാസ്കോ ഡ ഗാമ വരവ്', year: 1498, detailMl: 'സാമൂതിരിയുടെ കോഴിക്കോട് എത്തി'),
          PscTimelineEvent(labelMl: 'കുഞ്ഞാലി മരയ്ക്കാർ IV രക്തസാക്ഷിത്വം', year: 1600, detailMl: 'പോർച്ചുഗീസുകാർക്കെതിരെ വീരോചിത പോരാട്ടം'),
          PscTimelineEvent(labelMl: 'അവസാന മാമാങ്കം', year: 1755, detailMl: 'തിരുനാവായയിൽ നടന്ന അവസാന മാമാങ്കം'),
          PscTimelineEvent(labelMl: 'ടിപ്പുവിന്റെ മലബാർ അധിനിവേശം', year: 1788, detailMl: 'മലബാർ മൈസൂർ ഭരണത്തിലായി'),
        ];
      case 7:
        return const [
          PscTimelineEvent(labelMl: 'വാസ്കോ ഡ ഗാമ കാപ്പാട്', year: 1498, detailMl: 'പോർച്ചുഗീസ് യുഗത്തിന് തുടക്കം'),
          PscTimelineEvent(labelMl: 'ഫോർട്ട് മാനുവൽ നിർമ്മാണം', year: 1503, detailMl: 'ഇന്ത്യയിലെ ആദ്യ യൂറോപ്യൻ കോട്ട'),
          PscTimelineEvent(labelMl: 'ഡച്ചുകാർ കൊച്ചി പിടിച്ചു', year: 1663, detailMl: 'പോർച്ചുഗീസ് ആധിപത്യം അവസാനിച്ചു'),
          PscTimelineEvent(labelMl: 'ഹോർത്തൂസ് മലബാറിക്കസ്', year: 1678, detailMl: 'ആംസ്റ്റർഡാമിൽ ആദ്യ വാല്യം പ്രസിദ്ധീകരിച്ചു'),
        ];
      default:
        return const [
          PscTimelineEvent(labelMl: 'മാർത്താണ്ഡവർമ്മ അധികാരത്തിൽ', year: 1729, detailMl: 'ആധുനിക തിരുവിതാംകൂറിന് തുടക്കം'),
          PscTimelineEvent(labelMl: 'കുളച്ചൽ യുദ്ധം', year: 1741, detailMl: 'ഡച്ചുകാരെ പരാജയപ്പെടുത്തി'),
          PscTimelineEvent(labelMl: 'തൃപ്പടിദാനം', year: 1750, detailMl: 'രാജ്യം ശ്രീ പത്മനാഭസ്വാമിക്ക് സമർപ്പിച്ചു'),
          PscTimelineEvent(labelMl: 'നെടുങ്കോട്ട നിർമ്മാണം', year: 1761, detailMl: 'ധർമ്മരാജാവിന്റെ കാലത്ത് നിർമ്മിച്ചു'),
        ];
    }
  }

  static PscStatementTrapItem getStatementTrap(int chapter) {
    final cat = PocketPscExamCatalog.currentExam.category;
    if (cat == 'Teaching') {
      return const PscStatementTrapItem(
        segments: ['പിയാഷെയുടെ', 'Sensorimotor', 'ഘട്ടത്തിലാണ്', 'Conservation വികസിക്കുന്നത്'],
        trapIndex: 1,
        fixOptions: ['Concrete Operational', 'Preoperational', 'Formal Operational'],
        correctFixIndex: 0,
        explanationMl: '7–11 വയസ്സിലെ Concrete Operational Stage-ലാണ് Conservation വികസിക്കുന്നത്.',
      );
    }
    if (cat == 'Driver') {
      return const PscStatementTrapItem(
        segments: ['മുന്നറിയിപ്പ് ചിഹ്നങ്ങൾ', 'വൃത്താകൃതിയിൽ', '(Circle)', 'ആണ് വരയ്ക്കുന്നത്'],
        trapIndex: 1,
        fixOptions: ['ത്രികോണാകൃതിയിൽ', 'ചതുരാകൃതിയിൽ', 'അഷ്ടഭുജാകൃതിയിൽ'],
        correctFixIndex: 0,
        explanationMl: 'Cautionary (മുന്നറിയിപ്പ്) ചിഹ്നങ്ങൾ ത്രികോണാകൃതിയിലാണ് (Triangle).',
      );
    }
    if (cat == 'SSC & RRB') {
      return const PscStatementTrapItem(
        segments: ['ദക്ഷിണ റെയിൽവേയുടെ', 'ആസ്ഥാനം', 'ബംഗളൂരു', 'നഗരത്തിലാണ്'],
        trapIndex: 2,
        fixOptions: ['ചെന്നൈ', 'സെക്കന്തരാബാദ്', 'തിരുവനന്തപുരം'],
        correctFixIndex: 0,
        explanationMl: 'ചെന്നൈ ആണ് ദക്ഷിണ റെയിൽവേയുടെ (Southern Railway) ആസ്ഥാനം.',
      );
    }
    if (cat == 'Kerala Bank') {
      return const PscStatementTrapItem(
        segments: ['2019 നവംബർ 29-ന്', '10 ജില്ലാ ബാങ്കുകളെ', 'ലയിപ്പിച്ച്', 'കേരള ബാങ്ക് രൂപീകരിച്ചു'],
        trapIndex: 1,
        fixOptions: ['13 ജില്ലാ ബാങ്കുകളെ', '14 ജില്ലാ ബാങ്കുകളെ', '7 ജില്ലാ ബാങ്കുകളെ'],
        correctFixIndex: 0,
        explanationMl: '13 ജില്ലാ സഹകരണ ബാങ്കുകളെ ലയിപ്പിച്ചാണ് കേരള ബാങ്ക് രൂപീകരിച്ചത്.',
      );
    }
    if (cat == 'Devaswom') {
      return const PscStatementTrapItem(
        segments: ['തിരുവിതാംകൂർ', 'ദേവസ്വം ബോർഡിന്റെ', 'ആസ്ഥാനം', 'തൃശൂർ ആണ്'],
        trapIndex: 3,
        fixOptions: ['നന്തൻകോട് (തിരുവനന്തപുരം)', 'കോഴിക്കോട്', 'ഇരിങ്ങാലക്കുട'],
        correctFixIndex: 0,
        explanationMl: 'തിരുവനന്തപുരത്തെ നന്തൻകോടാണ് തിരുവിതാംകൂർ ദേവസ്വം ബോർഡിന്റെ ആസ്ഥാനം.',
      );
    }
    if (cat == 'Degree Level' || cat == 'High Court') {
      return const PscStatementTrapItem(
        segments: ['1978-ലെ', '44-ാം ഭേദഗതിയിലൂടെയാണ്', 'Socialist, Secular', 'ആമുഖത്തിൽ ചേർത്തത്'],
        trapIndex: 1,
        fixOptions: ['42-ാം ഭേദഗതി (1976)', '52-ാം ഭേദഗതി (1985)', '73-ാം ഭേദഗതി (1992)'],
        correctFixIndex: 0,
        explanationMl: '1976-ലെ 42-ാം ഭേദഗതിയിലൂടെയാണ് Socialist, Secular, Integrity ചേർത്തത്.',
      );
    }
    if (cat == 'Plus Two (+2)') {
      return const PscStatementTrapItem(
        segments: ['ഭരണഘടനയിലെ', 'Article 19', 'ഹൃദയവും ആത്മാവുമെന്ന്', 'അംബേദ്കർ വിശേഷിപ്പിച്ചു'],
        trapIndex: 1,
        fixOptions: ['Article 32', 'Article 21', 'Article 14'],
        correctFixIndex: 0,
        explanationMl: 'Article 32 (Right to Constitutional Remedies) ആണ് ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും.',
      );
    }
    switch (chapter) {
      case 9:
        return const PscStatementTrapItem(
          segments: ['1792-ലെ', 'മാവേലിക്കര ഉടമ്പടി', 'പ്രകാരം', 'മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ചു'],
          trapIndex: 1,
          fixOptions: ['ശ്രീരംഗപട്ടണം ഉടമ്പടി', 'തൃപ്പടിദാനം', 'മംഗലാപുരം ഉടമ്പടി'],
          correctFixIndex: 0,
          explanationMl: '1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടി പ്രകാരമാണ് മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ചത്.',
        );
      case 10:
        return const PscStatementTrapItem(
          segments: ['1809 ജനുവരി 11-ന്', 'പഴശ്ശിരാജ', 'പ്രസിദ്ധമായ', 'കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചു'],
          trapIndex: 1,
          fixOptions: ['വേലുത്തമ്പി ദളവ', 'പാലിയത്തച്ചൻ', 'മാർത്താണ്ഡവർമ്മ'],
          correctFixIndex: 0,
          explanationMl: 'വേലുത്തമ്പി ദളവയാണ് 1809 ജനുവരി 11-ന് കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചത്.',
        );
      case 11:
        return const PscStatementTrapItem(
          segments: ['1936 നവംബർ 12-ന്', 'ശ്രീമൂലം തിരുനാൾ', 'ക്ഷേത്രപ്രവേശന വിളംബരം', 'പുറപ്പെടുവിച്ചു'],
          trapIndex: 1,
          fixOptions: ['ശ്രീ ചിത്തിരതിരുനാൾ', 'സ്വാതിതിരുനാൾ', 'ധർമ്മരാജ'],
          correctFixIndex: 0,
          explanationMl: 'ശ്രീ ചിത്തിരതിരുനാൾ ബാലരാമവർമ്മയാണ് 1936 നവംബർ 12-ന് വിളംബരം പുറപ്പെടുവിച്ചത്.',
        );
      case 12:
        return const PscStatementTrapItem(
          segments: ['1903 മെയ് 15-ന്', 'ഡോ. പൽപ്പു', 'സെക്രട്ടറിയായി', 'SNDP യോഗം രൂപീകരിച്ചു'],
          trapIndex: 1,
          fixOptions: ['കുമാരനാശാൻ', 'ടി.കെ. മാധവൻ', 'സഹോദരൻ അയ്യപ്പൻ'],
          correctFixIndex: 0,
          explanationMl: 'കുമാരനാശാനായിരുന്നു SNDP യോഗത്തിന്റെ ആദ്യ സെക്രട്ടറി (ഡോ. പൽപ്പു ഉപാധ്യക്ഷൻ).',
        );
      default:
        return const PscStatementTrapItem(
          segments: ['1907-ൽ', 'അയ്യങ്കാളി', 'തിരുവിതാംകൂറിൽ', 'കല്ലുമാല സമരം നയിച്ചു'],
          trapIndex: 3,
          fixOptions: ['സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചു', 'വില്ലുവണ്ടി സമരം നയിച്ചു', 'NSS സ്ഥാപിച്ചു'],
          correctFixIndex: 0,
          explanationMl: '1907-ൽ സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചു; കല്ലുമാല സമരം 1915-ലായിരുന്നു.',
        );
    }
  }

  static PscRpgEncounter getRpgEncounter(int chapter) {
    final cat = PocketPscExamCatalog.currentExam.category;
    if (cat == 'Teaching') {
      return const PscRpgEncounter(
        heroNameMl: 'ഡോ. എസ്. രാധാകൃഷ്ണൻ',
        heroEmoji: '👩‍🏫',
        quoteMl: '“അധ്യാപകരാണ് ഒരു രാഷ്ട്രത്തിന്റെ യഥാർത്ഥ ശിൽപ്പികൾ!”',
        challengePromptMl: 'Pedagogy & Child Psychology ചോദ്യങ്ങൾ ജയിച്ച് Teaching Day 1 സ്വന്തമാക്കൂ!',
      );
    }
    if (cat == 'Driver') {
      return const PscRpgEncounter(
        heroNameMl: 'മോട്ടോർ വെഹിക്കിൾ ഇൻസ്പെക്ടർ',
        heroEmoji: '🚐',
        quoteMl: '“ഓരോ ട്രാഫിക് ചിഹ്നവും റോഡിലെ ഓരോ ജീവനും സംരക്ഷിക്കുന്നു!”',
        challengePromptMl: 'MV Act & Traffic Sign ചോദ്യങ്ങൾ 60 സെക്കൻഡിൽ ജയിക്കൂ!',
      );
    }
    if (cat == 'SSC & RRB') {
      return const PscRpgEncounter(
        heroNameMl: 'ലോക്കോ പൈലറ്റ് & ക്വാണ്ട് മാസ്റ്റർ',
        heroEmoji: '🚆',
        quoteMl: '“വേഗതയും കൃത്യതയുമാണ് SSC & RRB CBT വിജയരഹസ്യം!”',
        challengePromptMl: '60 സെക്കൻഡിൽ Railway & Quant ചോദ്യങ്ങൾ ജയിക്കൂ!',
      );
    }
    if (cat == 'Kerala Bank') {
      return const PscRpgEncounter(
        heroNameMl: 'സഹകരണ ബാങ്ക് ഗുരു',
        heroEmoji: '🏦',
        quoteMl: '“ഒരുമയിലൂടെ വളർച്ച — സഹകരണ നിയമം 1969 ആണ് കരുത്ത്!”',
        challengePromptMl: 'Banking & Co-op Act ചോദ്യങ്ങൾ ജയിച്ച് Day 1 പൂർത്തിയാക്കൂ!',
      );
    }
    if (cat == 'Devaswom') {
      return const PscRpgEncounter(
        heroNameMl: 'ക്ഷേത്ര പൈതൃക പണ്ഡിതൻ',
        heroEmoji: '🛕',
        quoteMl: '“കേരളത്തിന്റെ ക്ഷേത്ര കലകളും ദേവസ്വം ചരിത്രവുമാണ് നമ്മുടെ സാംസ്കാരിക പൈതൃകം!”',
        challengePromptMl: 'Devaswom & Heritage ചോദ്യങ്ങൾ ജയിക്കൂ!',
      );
    }
    switch (chapter) {
      case 14:
        return const PscRpgEncounter(
          heroNameMl: 'വക്കം അബ്ദുൾ ഖാദർ മൗലവി',
          heroEmoji: '📰',
          quoteMl: '“1905-ൽ ഞാൻ ആരംഭിച്ച സ്വദേശാഭിമാനി പത്രം ജനങ്ങളുടെ ശബ്ദമായിരുന്നു!”',
          challengePromptMl: '60 സെക്കൻഡിനുള്ളിൽ എല്ലാ ചോദ്യങ്ങൾക്കും ശരിയുത്തരം നൽകി പത്രം അൺലോക്ക് ചെയ്യൂ!',
        );
      case 15:
        return const PscRpgEncounter(
          heroNameMl: 'മന്നത്ത് പത്മനാഭൻ',
          heroEmoji: '🎭',
          quoteMl: '“1914-ൽ പെരുന്നയിൽ NSS-ഉം 1924-ൽ സവർണ്ണജാഥയും നമ്മൾ നയിച്ചു!”',
          challengePromptMl: '60 സെക്കൻഡ് ടൈമർ തീരുന്നതിന് മുമ്പ് ബോസ് ചോദ്യങ്ങൾ ജയിക്കൂ!',
        );
      case 16:
        return const PscRpgEncounter(
          heroNameMl: 'കെ. കേളപ്പൻ (കേരള ഗാന്ധി)',
          heroEmoji: '🕊️',
          quoteMl: '“വൈക്കത്തും ഗുരുവായൂരും സത്യഗ്രഹത്തിലൂടെ നമ്മൾ ചരിത്രം തിരുത്തി!”',
          challengePromptMl: 'സത്യാഗ്രഹ പോരാട്ടത്തിലെ 4 ചോദ്യങ്ങൾ ജയിച്ച് ചാപ്റ്റർ സ്വന്തമാക്കൂ!',
        );
      case 17:
        return const PscRpgEncounter(
          heroNameMl: 'ഡോ. പൽപ്പു & ജി.പി. പിള്ള',
          heroEmoji: '✍️',
          quoteMl: '“1891 മലയാളി മെമ്മോറിയലും 1896 ഈഴവ മെമ്മോറിയലും അവകാശങ്ങളുടെ നാഴികക്കല്ലുകളാണ്!”',
          challengePromptMl: 'മെമ്മോറിയലുകളുടെ ചരിത്രം തെളിയിക്കാൻ 4 ചോദ്യങ്ങൾ ജയിക്കൂ!',
        );
      default:
        return const PscRpgEncounter(
          heroNameMl: 'സി. കേശവൻ (കോഴഞ്ചേരി)',
          heroEmoji: '🚩',
          quoteMl: '“നിവർത്തന പ്രക്ഷോഭവും പുന്നപ്ര-വയലാറും കേരളത്തിന്റെ ജനാധിപത്യത്തിന് വഴിയൊരുക്കി!”',
          challengePromptMl: 'അവസാന ചാപ്റ്റർ ബോസ് യുദ്ധം ജയിച്ച് Day 1 പൂർത്തിയാക്കൂ!',
        );
    }
  }
}
