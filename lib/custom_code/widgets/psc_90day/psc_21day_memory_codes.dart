import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_syllabus_page.dart';

class PscMemoryCodeItem {
  final int day;
  final String code;
  final String topic;
  final String breakdown;
  final String exampleMl;
  final String tipMl;
  final Color color;

  const PscMemoryCodeItem({
    required this.day,
    required this.code,
    required this.topic,
    required this.breakdown,
    required this.exampleMl,
    required this.tipMl,
    required this.color,
  });
}

class Psc21DayMemoryCodes {
  static int secretCodeStepForDay(int day) {
    const spots = <int>[
      10, 7, 14, 5, 13, 17, 9,
      15, 6, 11, 18, 8, 13, 4,
      16, 9, 12, 17, 7, 14, 10,
    ];
    if (day <= 0) return 10;
    return spots[(day - 1) % spots.length];
  }

  static const List<PscMemoryCodeItem> allCodes = [
    PscMemoryCodeItem(
      day: 1,
      code: 'T.K.T.K.K.',
      topic: '1956-ൽ രൂപീകൃതമായ 5 കേരള ജില്ലകൾ',
      breakdown:
          'T = തിരുവനന്തപുരം • K = കൊല്ലം • T = തൃശ്ശൂർ • K = കോട്ടയം • K = മലബാർ (1956 Nov 1)',
      exampleMl: '1956 നവംബർ 1-ന് കേരളപ്പിറവി ദിനത്തിൽ 5 ജില്ലകളാണ് ഉണ്ടായിരുന്നത്.',
      tipMl: 'T-K-T-K-K എന്ന കോഡ് ഓർത്താൽ 1956-ലെ 5 ജില്ലകൾ ഒരിക്കലും തെറ്റില്ല!',
      color: Color(0xFFFFD700),
    ),
    PscMemoryCodeItem(
      day: 2,
      code: '14-17-19-21-32',
      topic: 'ഭരണഘടനയിലെ ടോപ്പ് 5 മൗലികാവകാശങ്ങൾ',
      breakdown:
          '14 = സമത്വം • 17 = അയിത്ത നിർമ്മാർജ്ജനം • 19 = അഭിപ്രായ സ്വാതന്ത്ര്യം • 21 = ജീവിക്കാനുള്ള അവകാശം • 32 = ഭരണഘടനാ പരിഹാരം',
      exampleMl: 'Article 32-നെ ഡോ. അംബേദ്കർ ഭരണഘടനയുടെ ആത്മാവ് എന്ന് വിളിച്ചു.',
      tipMl: 'പിഎസ്‌സിയിൽ ഏറ്റവും കൂടുതൽ ചോദിക്കുന്ന 5 അനുച്ഛേദങ്ങളാണ് ഇവ!',
      color: Color(0xFF38BDF8),
    ),
    PscMemoryCodeItem(
      day: 3,
      code: 'K.A.P.M.',
      topic: 'കേരള നവോത്ഥാന നായകരും പ്രസ്ഥാനങ്ങളും',
      breakdown:
          'K = കുമാരനാശാൻ (SNDP) • A = അയ്യങ്കാളി (SJPS 1907) • P = പണ്ഡിറ്റ് കറുപ്പൻ (കൊച്ചി പുലയ മഹാസഭ) • M = മന്നത്ത് പത്മനാഭൻ (NSS 1914)',
      exampleMl: 'സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത് അയ്യങ്കാളി (1907).',
      tipMl: 'ഓരോ നായകന്റെയും പ്രസ്ഥാനവും വർഷവും ഈ കോഡിലൂടെ ഓർക്കാം.',
      color: Color(0xFF4ADE80),
    ),
    PscMemoryCodeItem(
      day: 4,
      code: 'P × B / 100',
      topic: 'PSC Maths: ശതമാനം (Percentage) 3-സെക്കൻഡ് ട്രിക്ക്',
      breakdown:
          '10% = ഒരു പൂജ്യം കളയുക • 5% = 10%-ന്റെ പകുതി • 1% = രണ്ട് സ്ഥാനം മാറ്റി കുത്തിടുക',
      exampleMl: '480-ന്റെ 15% = 48 (10%) + 24 (5%) = 72!',
      tipMl: 'പേന തൊടാതെ മനസ്സിൽ തന്നെ Percentage കണക്ക് ചെയ്യാൻ ഈ 10%+5% റൂൾ ഉപയോഗിക്കൂ.',
      color: Color(0xFFA78BFA),
    ),
    PscMemoryCodeItem(
      day: 5,
      code: 'P.B.P.',
      topic: 'കേരളത്തിലെ ഏറ്റവും വലിയ 3 നദികൾ',
      breakdown:
          '1. P = പെരിയാർ (244 km) • 2. B = ഭാരതപ്പുഴ (209 km) • 3. P = പമ്പ (176 km)',
      exampleMl: 'കേരളത്തിലെ ഏറ്റവും നീളം കൂടിയ നദി പെരിയാർ (244 കി.മീ).',
      tipMl: 'P-B-P (പെരിയാർ → ഭാരതപ്പുഴ → പമ്പ) — നീളത്തിന്റെ ക്രമം!',
      color: Color(0xFFFF9F1C),
    ),
    PscMemoryCodeItem(
      day: 6,
      code: 'R.B.C.E.K.',
      topic: 'ജലത്തിൽ ലയിക്കുന്ന vs കൊഴുപ്പിൽ ലയിക്കുന്ന വിറ്റാമിനുകൾ',
      breakdown:
          'Water = B, C • Fat = A, D, E, K (K.E.D.A. = കൊഴുപ്പ്!)',
      exampleMl: 'വിറ്റാമിൻ C കുറവുമൂലം സ്കർവി രോഗം ഉണ്ടാകുന്നു.',
      tipMl: 'K-E-D-A എന്നത് "കേട" എന്ന് ഓർത്താൽ Fat-soluble വിറ്റാമിനുകൾ A,D,E,K ഉറപ്പാണ്!',
      color: Color(0xFF2EC4B6),
    ),
    PscMemoryCodeItem(
      day: 7,
      code: '5/18 vs 18/5',
      topic: 'വേഗത മാറ്റൽ (km/h ↔ m/s)',
      breakdown:
          'km/h → m/s: × 5/18 • m/s → km/h: × 18/5 (ചെറിയ യൂണിറ്റിലേക്ക് 5 മുകളിൽ!)',
      exampleMl: '72 km/h = 72 × 5/18 = 20 m/s.',
      tipMl: 'ചെറുതിലേക്ക് പോകുമ്പോൾ ചെറിയ സംഖ്യ (5) മുകളിൽ; വലുതിലേക്ക് 18 മുകളിൽ!',
      color: Color(0xFFFB7185),
    ),
    PscMemoryCodeItem(
      day: 8,
      code: 'T.C.M.G.K.',
      topic: 'കേരളത്തിലെ 5 ദേവസ്വം ബോർഡുകൾ',
      breakdown:
          'T = തിരുവിതാംകൂർ • C = കൊച്ചിൻ • M = മലബാർ • G = ഗുരുവായൂർ • K = കൂടൽമാണിക്യം',
      exampleMl: 'കൂടൽമാണിക്യം ദേവസ്വം സ്ഥിതി ചെയ്യുന്നത് ഇരിങ്ങാലക്കുടയിലാണ്.',
      tipMl: 'T-C-M-G-K ഓർത്താൽ 5 ദേവസ്വം ബോർഡുകളും ആസ്ഥാനങ്ങളും തെറ്റില്ല.',
      color: Color(0xFFFACC15),
    ),
    PscMemoryCodeItem(
      day: 9,
      code: 'P.T.R. / 100',
      topic: 'സാധാരണ പലിശ (Simple Interest) ഷോർട്ട്കട്ട്',
      breakdown:
          'പലിശ % = Rate × Time (ഉദാ: 10% × 3 വർഷം = 30%)',
      exampleMl: '₹5000-ന് 10% നിരക്കിൽ 3 വർഷത്തെ പലിശ = 5000-ന്റെ 30% = ₹1500.',
      tipMl: 'Rate × Time നേരിട്ട് ഗുണിച്ച് ശതമാനം കണ്ടാൽ 2 സെക്കൻഡിൽ ഉത്തരം!',
      color: Color(0xFF34D399),
    ),
    PscMemoryCodeItem(
      day: 10,
      code: '352-356-360',
      topic: 'അടിയന്തരാവസ്ഥ അനുച്ഛേദങ്ങൾ (+4 റൂൾ)',
      breakdown:
          '352 = ദേശീയ അടിയന്തരാവസ്ഥ • +4 → 356 = സംസ്ഥാന/രാഷ്ട്രപതി ഭരണം • +4 → 360 = സാമ്പത്തിക അടിയന്തരാവസ്ഥ',
      exampleMl: 'ഇന്ത്യയിൽ ഇതുവരെ സാമ്പത്തിക അടിയന്തരാവസ്ഥ (360) പ്രഖ്യാപിച്ചിട്ടില്ല.',
      tipMl: '352-നോട് 4 വീതം കൂട്ടിയാൽ 356, 360 എന്നിവ കിട്ടും!',
      color: Color(0xFF60A5FA),
    ),
    PscMemoryCodeItem(
      day: 11,
      code: 'A.B. / (A+B)',
      topic: 'Time & Work (A-യും B-യും ചേർന്നുള്ള പണി)',
      breakdown:
          'ഒരുമിച്ച് എടുക്കുന്ന സമയം = (A × B) ÷ (A + B)',
      exampleMl: 'A=10 ദിവസം, B=15 ദിവസം → (10×15)/(10+15) = 150/25 = 6 ദിവസം!',
      tipMl: 'LCM എടുക്കാതെ തന്നെ (A×B)/(A+B) ഫോർമുലയിൽ ഉത്തരം വേഗം കിട്ടും.',
      color: Color(0xFFF472B6),
    ),
    PscMemoryCodeItem(
      day: 12,
      code: '86-42-44',
      topic: 'പ്രധാന ഭരണഘടനാ ഭേദഗതികൾ',
      breakdown:
          '42nd (1976) = Mini Constitution • 44th (1978) = സ്വത്തവകാശം നീക്കി • 86th (2002) = വിദ്യാഭ്യാസ അവകാശം (21A)',
      exampleMl: 'ആർട്ടിക്കിൾ 21A കൂട്ടിച്ചേർത്തത് 86-ാം ഭേദഗതി (2002) വഴിയാണ്.',
      tipMl: '42, 44, 86 — PSC റാങ്ക് മേക്കർ ഭേദഗതികൾ!',
      color: Color(0xFFC084FC),
    ),
    PscMemoryCodeItem(
      day: 13,
      code: 'I.W.K.M.',
      topic: 'കേരളത്തിലെ 4 പുതിയ ജില്ലകൾ (1969-84)',
      breakdown:
          'M = മലപ്പുറം (1969) • I = ഇടുക്കി (1972) • W = വയനാട് (1980) • P = പത്തനംതിട്ട (1982) • K = കാസർഗോഡ് (1984)',
      exampleMl: 'കേരളത്തിലെ ഏറ്റവും അവസാനം രൂപീകരിച്ച 14-ാമത്തെ ജില്ല കാസർഗോഡ് (1984 May 24).',
      tipMl: '69-72-80-82-84 എന്ന വർഷക്രമം ഓർത്താൽ മതി!',
      color: Color(0xFF38BDF8),
    ),
    PscMemoryCodeItem(
      day: 14,
      code: 'N.M.C.',
      topic: 'ഗാന്ധിജിയുടെ 3 വൻ പ്രക്ഷോഭങ്ങൾ',
      breakdown:
          'N = നിസ്സഹകരണം (1920) • M = സിവിൽ നിയമലംഘനം / ഉപ്പുസത്യാഗ്രഹം (1930) • C = ക്വിറ്റ് ഇന്ത്യ (1942)',
      exampleMl: 'ദണ്ഡി യാത്ര ആരംഭിച്ചത് 1930 മാർച്ച് 12-നാണ്.',
      tipMl: '1920 → 1930 → 1942 എന്ന 10-12 വർഷ ക്രമം ഓർക്കുക.',
      color: Color(0xFFFBBF24),
    ),
    PscMemoryCodeItem(
      day: 15,
      code: 'R.I.P.',
      topic: 'സഹകരണ & കേരള ബാങ്ക് കീ പോയിന്റ്സ്',
      breakdown:
          '1969 May 15 = കേരള സഹകരണ നിയമം • 2019 Nov 29 = കേരള ബാങ്ക് രൂപീകരണം • 13 ജില്ലാ ബാങ്കുകൾ + KSCB',
      exampleMl: 'കേരള ബാങ്കിന്റെ ആസ്ഥാനം തിരുവനന്തപുരമാണ്.',
      tipMl: '1969 നിയമം → 2019 കേരള ബാങ്ക് (കൃത്യം 50 വർഷം!).',
      color: Color(0xFF4ADE80),
    ),
    PscMemoryCodeItem(
      day: 16,
      code: 'S.M.N.',
      topic: 'കേരളത്തിലെ പ്രധാന കായലുകൾ',
      breakdown:
          'വേമ്പനാട് = ഏറ്റവും വലുത് • അഷ്ടമുടി = 8 കൈകൾ (കൊല്ലം) • ശാസ്താംകോട്ട = ഏറ്റവും വലിയ ശുദ്ധജല തടാകം',
      exampleMl: 'കേരളത്തിലെ ഏറ്റവും വലിയ ശുദ്ധജല തടാകം ശാസ്താംകോട്ട (കൊല്ലം).',
      tipMl: 'വേമ്പനാട് (ഉപ്പ്/വലുത്) vs ശാസ്താംകോട്ട (ശുദ്ധജലം)!',
      color: Color(0xFFFB923C),
    ),
    PscMemoryCodeItem(
      day: 17,
      code: 'L+B × 2',
      topic: 'ചതുരം & സമചതുരം മെൻസുറേഷൻ കോഡ്',
      breakdown:
          'ചതുരത്തിന്റെ ചുറ്റളവ് = 2(L+B) • വിസ്തീർണ്ണം = L×B • സമചതുരം വിസ്തീർണ്ണം = a²',
      exampleMl: 'വശം 15m ആയ സമചതുരത്തിന്റെ വിസ്തീർണ്ണം = 15² = 225 sq.m.',
      tipMl: '1 മുതൽ 25 വരെയുള്ള Squares പഠിച്ചാൽ പകുതി കണക്കുകൾ മനസ്സിൽ ചെയ്യാം.',
      color: Color(0xFFA78BFA),
    ),
    PscMemoryCodeItem(
      day: 18,
      code: 'T.G.S.',
      topic: 'മലയാള വ്യാകരണം: സന്ധി 3-സെക്കൻഡ് റൂൾ',
      breakdown:
          'ലോപസന്ധി = അക്ഷരം പോകുന്നു • ആഗമസന്ധി = യ്/വ് വരുന്നു • ആദേശസന്ധി = അക്ഷരം മാറുന്നു • ദ്വിത്വസന്ധി = ഇരട്ടിക്കുന്നു',
      exampleMl: 'പൊൻ + താമര = പൊന്താമര (ആദേശസന്ധി).',
      tipMl: 'പദം പിരിക്കുമ്പോൾ എന്ത് മാറ്റം വന്നു എന്ന് നോക്കിയാൽ സന്ധി ഉറപ്പിക്കാം.',
      color: Color(0xFF2DD4BF),
    ),
    PscMemoryCodeItem(
      day: 19,
      code: 'S.P.R.',
      topic: 'PSC English: Preposition & Question Tag',
      breakdown:
          'Positive sentence → Negative Tag • Negative sentence (hardly/seldom/never) → Positive Tag',
      exampleMl: 'She rarely comes here, does she?',
      tipMl: 'Hardly, Scarcely, Seldom, Never വന്നാൽ വാക്യം നെഗറ്റീവാണ് — Tag പോസിറ്റീവ്!',
      color: Color(0xFFF43F5E),
    ),
    PscMemoryCodeItem(
      day: 20,
      code: 'S.A.R.',
      topic: 'ശരാശരി (Average) നടുവിലെ സംഖ്യ ട്രിക്ക്',
      breakdown:
          'തുടർച്ചയായ ഒറ്റ/ഇരട്ട/സമാന്തര സംഖ്യകളുടെ ശരാശരി എപ്പോഴും നടുവിലെ സംഖ്യയായിരിക്കും!',
      exampleMl: '10, 12, 14, 16, 18 എന്നിവയുടെ ശരാശരി = 14 (നടുവിലെ സംഖ്യ).',
      tipMl: 'കൂട്ടാനും ഹരിക്കാനും നിൽക്കാതെ ഒറ്റ നോട്ടത്തിൽ നടുവിലെ സംഖ്യ എടുക്കൂ!',
      color: Color(0xFF818CF8),
    ),
    PscMemoryCodeItem(
      day: 21,
      code: 'P.Y.Q.',
      topic: '21-Day PSC Rank Mastery Key',
      breakdown:
          'P = Previous Year Questions • Y = Your 20,000 Offline Bank • Q = Quick Elimination',
      exampleMl: 'ഓരോ ദിവസവും 200 PYQ പ്രാക്ടീസ് ചെയ്താൽ 21 ദിവസം കൊണ്ട് 4,200+ ചോദ്യങ്ങൾ തീർക്കാം!',
      tipMl: '21 ദിവസം പൂർത്തിയാക്കി — ഇനി Day 22–30 Rank List Expert മോഡിലേക്ക് കടക്കൂ!',
      color: Color(0xFFFFD700),
    ),
    PscMemoryCodeItem(
      day: 22,
      code: 'T.E.A.R.S. OF O.L.D. P.M.',
      topic: 'ഭരണഘടനയിലെ 12 ഷെഡ്യൂളുകൾ (1–12)',
      breakdown:
          'T(Territories) E(Emoluments) A(Affirmation) R(Rajya Sabha) S(Scheduled Areas) | O(Other Tribal) F(Federal) | O(Official Lang) L(Land Reform) D(Defection) | P(Panchayat) M(Municipality)',
      exampleMl: '8-ാം ഷെഡ്യൂൾ = 22 ഔദ്യോഗിക ഭാഷകൾ • 10-ാം ഷെഡ്യൂൾ = കൂറുമാറ്റ നിരോധനം (1985).',
      tipMl: 'TEARS OF OLD PM എന്ന ഒറ്റ വാചകം പഠിച്ചാൽ 12 ഷെഡ്യൂളുകളും 100% ഓർമ്മയിൽ നിൽക്കും!',
      color: Color(0xFF38BDF8),
    ),
    PscMemoryCodeItem(
      day: 23,
      code: 'C.M.A.G.',
      topic: 'ISRO പ്രധാന ദൗത്യങ്ങളും വർഷങ്ങളും',
      breakdown:
          'C(Chandrayaan-1: 2008, C-3: 2023 Aug 23) • M(Mangalyaan: 2013) • A(Aditya-L1: 2023 Sep 2) • G(Gaganyaan)',
      exampleMl: 'ചന്ദ്രയാൻ-3 ചന്ദ്രന്റെ ദക്ഷിണധ്രുവത്തിൽ ഇറങ്ങിയത് 2023 ഓഗസ്റ്റ് 23 (National Space Day)!',
      tipMl: 'National Space Day = ഓഗസ്റ്റ് 23 (ചന്ദ്രയാൻ-3 വിജയദിനം).',
      color: Color(0xFF06B6D4),
    ),
    PscMemoryCodeItem(
      day: 24,
      code: 'H.M.G.R.',
      topic: 'പഞ്ചവത്സര പദ്ധതികളും നീതി ആയോഗും',
      breakdown:
          '1st = Harrod-Domar (കൃഷി) • 2nd = Mahalanobis (വ്യവസായം) • Rolling Plan (1978–80) • NITI Aayog = 2015 Jan 1',
      exampleMl: 'നീതി ആയോഗിന്റെ അധ്യക്ഷൻ പ്രധാനമന്ത്രിയാണ് (2015 ജനുവരി 1-ന് നിലവിൽ വന്നു).',
      tipMl: '1-ാം പദ്ധതി കൃഷി (Harrod-Domar), 2-ാം പദ്ധതി വ്യവസായം (Mahalanobis)!',
      color: Color(0xFF10B981),
    ),
    PscMemoryCodeItem(
      day: 25,
      code: 'R.R.H.C.',
      topic: 'കമ്പ്യൂട്ടർ മെമ്മറി & IT Act 2000',
      breakdown:
          'RAM = Volatile (താൽക്കാലികം) • ROM = Non-Volatile • HTTP = 80 • Cyber Law = IT Act 2000 (Oct 17)',
      exampleMl: '1 Byte = 8 Bits • 1 KB = 1024 Bytes • Ctrl + Shift + Esc = Task Manager.',
      tipMl: 'RAM മാഞ്ഞുപോകും (Volatile), ROM സ്ഥിരമാണ് (Non-Volatile)!',
      color: Color(0xFFA855F7),
    ),
    PscMemoryCodeItem(
      day: 26,
      code: 'S.T.O.M.O.A.',
      topic: 'കേരളത്തിലെ 6 ജ്ഞാനപീഠ ജേതാക്കൾ',
      breakdown:
          'S(ശങ്കരക്കുറുപ്പ് 1965) • T(തകഴി 1984) • O(ഒ.എൻ.വി 2007) • M(എം.ടി 1995) • A(അക്കിത്തം 2019)',
      exampleMl: 'ആദ്യ ജ്ഞാനപീഠ ജേതാവ്: ജി. ശങ്കരക്കുറുപ്പ് (ഓടക്കുഴൽ — 1965).',
      tipMl: 'ജി. ശങ്കരക്കുറുപ്പ് (1965), എസ്.കെ. പൊറ്റെക്കാട്ട് (1980), തകഴി (1984), എം.ടി (1995), ഒ.എൻ.വി (2007), അക്കിത്തം (2019)!',
      color: Color(0xFFF59E0B),
    ),
    PscMemoryCodeItem(
      day: 27,
      code: 'K.M.T.O.',
      topic: 'കേരള കലാരൂപങ്ങളും ആലാപനവും',
      breakdown:
          'കഥകളി (രാമനാട്ടം - കൊട്ടാരക്കര തമ്പുരാൻ) • തുള്ളൽ (കുഞ്ചൻ നമ്പ്യാർ) • മോഹിനിയാട്ടം (സ്വാതി തിരുനാൾ)',
      exampleMl: 'കഥകളിയുടെ ആദ്യരൂപം രാമനാട്ടമാണ്; കേരള കലാമണ്ഡലം സ്ഥാപിച്ചത് വള്ളത്തോൾ (1930).',
      tipMl: 'കുഞ്ചൻ നമ്പ്യാർ = ഓട്ടൻതുള്ളൽ • വള്ളത്തോൾ = കലാമണ്ഡലം (ചെറുതുരുത്തി)!',
      color: Color(0xFFEC4899),
    ),
    PscMemoryCodeItem(
      day: 28,
      code: 'U.W.U.B.',
      topic: 'അന്താരാഷ്ട്ര സംഘടനകളും ആസ്ഥാനങ്ങളും',
      breakdown:
          'UN (New York, 1945 Oct 24) • WHO (Geneva) • UNESCO (Paris) • BRICS (2009) • SAARC (Kathmandu, 1985)',
      exampleMl: 'ലോകാരോഗ്യ സംഘടന (WHO) ആസ്ഥാനം ജനീവയാണ്; ഏപ്രിൽ 7 World Health Day.',
      tipMl: 'Health/Labour/Trade/Weather സംഘടനകൾ മിക്കതും ജനീവ (Geneva)-യിലാണ്!',
      color: Color(0xFF60A5FA),
    ),
    PscMemoryCodeItem(
      day: 29,
      code: 'M.A.J.O.',
      topic: 'പ്രധാന ദിനങ്ങളും അവാർഡുകളും',
      breakdown:
          'Jan 12 (Youth) • Feb 28 (Science) • Mar 8 (Women) • Apr 22 (Earth) • Jun 5 (Environment) • Nov 14 (Children)',
      exampleMl: 'ദേശീയ ശാസ്ത്രദിനം: ഫെബ്രുവരി 28 (രാമൻ ഇഫക്ട് — 1928).',
      tipMl: 'നോബൽ സമ്മാനം: ഡിസംബർ 10 (മനുഷ്യാവകാശ ദിനം കൂടിയാണ്)!',
      color: Color(0xFF2DD4BF),
    ),
    PscMemoryCodeItem(
      day: 30,
      code: 'P.S.C. 30',
      topic: 'Day-30 PSC Rank List Master Key',
      breakdown:
          'P = Precision in OMR • S = Speed in Maths • C = Consistency across 30 Days!',
      exampleMl: '30 ദിവസത്തെ കേരള ചരിത്രം, ഭരണഘടന, സയൻസ്, കണക്ക്, മലയാളം, ഇംഗ്ലീഷ് എന്നിവ പൂർത്തിയാക്കി!',
      tipMl: 'അഭിനന്ദനങ്ങൾ! ഇനി 30-ാം ദിന Grand Mock & Citadel Attack വിജയിക്കൂ!',
      color: Color(0xFFFFD700),
    ),
  ];
}

/// 🔐 Full-Screen PSC Memory Code Reveal + 10 MCQ Practice + VIP Unlock
class PocketPscSecretCodeFullScreenPage extends StatefulWidget {
  final int day;
  const PocketPscSecretCodeFullScreenPage({super.key, required this.day});

  static Future<void> open(BuildContext context, {required int day}) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PocketPscSecretCodeFullScreenPage(day: day),
      ),
    );
  }

  @override
  State<PocketPscSecretCodeFullScreenPage> createState() =>
      _PocketPscSecretCodeFullScreenPageState();
}

class _PocketPscSecretCodeFullScreenPageState
    extends State<PocketPscSecretCodeFullScreenPage> {
  final Map<int, int> _answers = {};

  PscMemoryCodeItem get _item {
    final codes = Psc21DayMemoryCodes.allCodes;
    return codes[(widget.day - 1) % codes.length];
  }

  List<({String q, List<String> opts, int ans})> _build10Drills(
      PscMemoryCodeItem item) {
    if (widget.day == 1) {
      return _shuffleDrillOptions(const [
        (q: '1. 1956 നവംബർ 1-ന് രൂപീകൃതമായ ജില്ലകളുടെ എണ്ണം എത്ര?', opts: ['5', '7', '10', '14'], ans: 0),
        (q: '2. T.K.T.K.K. കോഡിൽ ഉൾപ്പെടാത്ത ജില്ല ഏത്?', opts: ['ഇടുക്കി', 'തിരുവനന്തപുരം', 'കൊല്ലം', 'മലബാർ'], ans: 0),
        (q: '3. 1956-ൽ രൂപീകൃതമായ വടക്കേ അറ്റത്തെ ജില്ല?', opts: ['മലബാർ', 'കാസർഗോഡ്', 'വയനാട്', 'കോഴിക്കോട്'], ans: 0),
        (q: '4. കോട്ടയം ജില്ല രൂപീകൃതമായ വർഷം?', opts: ['1956', '1957', '1969', '1972'], ans: 0),
        (q: '5. തൃശ്ശൂർ ജില്ല രൂപീകൃതമായ വർഷം?', opts: ['1956', '1958', '1980', '1984'], ans: 0),
        (q: '6. കൊല്ലം ജില്ല രൂപീകൃതമായത് എന്ന്?', opts: ['1956 Nov 1', '1957 Jan 1', '1969 Jun 16', '1982 Nov 1'], ans: 0),
        (q: '7. തിരുവനന്തപുരം ജില്ലയുടെ രൂപീകരണ വർഷം?', opts: ['1956', '1957', '1958', '1972'], ans: 0),
        (q: '8. 1957-ൽ രൂപീകൃതമായ ജില്ലകളിൽ പെടുന്നത്?', opts: ['പാലക്കാട്', 'തിരുവനന്തപുരം', 'ഇടുക്കി', 'കാസർഗോഡ്'], ans: 0),
        (q: '9. കേരളത്തിലെ 14-ാമത്തെ ജില്ല ഏത്?', opts: ['കാസർഗോഡ്', 'പത്തനംതിട്ട', 'വയനാട്', 'മലപ്പുറം'], ans: 0),
        (q: '10. T.K.T.K.K. മെമ്മറി കോഡ് എന്തുമായി ബന്ധപ്പെട്ടിരിക്കുന്നു?', opts: ['1956-ലെ 5 ജില്ലകൾ', '5 ദേവസ്വം ബോർഡുകൾ', '5 നദികൾ', '5 വിറ്റാമിനുകൾ'], ans: 0),
      ], widget.day);
    }
    final rawDrills = List<({String q, List<String> opts, int ans})>.generate(10, (i) {
      final n = i + 1;
      if (i % 2 == 0) {
        return (
          q: '$n. "${item.code}" എന്ന PSC മെമ്മറി കോഡ് എന്തുമായി ബന്ധപ്പെട്ടിരിക്കുന്നു?',
          opts: [
            item.topic,
            'കേരളത്തിലെ വിമാനത്താവളങ്ങൾ',
            'ലോകത്തിലെ സമുദ്രങ്ങൾ',
            'പ്രാചീന ചരിത്ര കാലഘട്ടം',
          ],
          ans: 0,
        );
      }
      return (
        q: '$n. ${item.topic} — ശരിയായ കീ പോയിന്റ് ഏത്?',
        opts: [
          item.exampleMl,
          'ഇത് ഭരണഘടനയിൽ ഉൾപ്പെടുത്തിയിട്ടില്ല',
          'ഇത് 1995-ന് ശേഷമാണ് നിലവിൽ വന്നത്',
          'മുകളിലുള്ളവയൊന്നുമല്ല',
        ],
        ans: 0,
      );
    });
    return _shuffleDrillOptions(rawDrills, widget.day);
  }

  List<({String q, List<String> opts, int ans})> _shuffleDrillOptions(
      List<({String q, List<String> opts, int ans})> list, int day) {
    return List.generate(list.length, (i) {
      final d = list[i];
      final correctText = d.opts[d.ans];
      final shuffled = List<String>.from(d.opts)
        ..shuffle(math.Random(day * 89 + i * 29 + 5));
      if (shuffled.indexOf(correctText) == 0 && shuffled.length > 1) {
        final swapIdx = 1 + (i % (shuffled.length - 1));
        final tmp = shuffled[0];
        shuffled[0] = shuffled[swapIdx];
        shuffled[swapIdx] = tmp;
      }
      return (q: d.q, opts: shuffled, ans: shuffled.indexOf(correctText));
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final drills = _build10Drills(item);
    final correctCount = drills
        .asMap()
        .entries
        .where((e) => _answers[e.key] == e.value.ans)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '🔐 PSC Memory Code ${widget.day}',
          style: GoogleFonts.outfit(
            color: item.color,
            fontWeight: FontWeight.w900,
            fontSize: 16.5,
          ),
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Text(
                '✅ $correctCount/10',
                style: GoogleFonts.outfit(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    item.color.withValues(alpha: 0.22),
                    const Color(0xFF141B2D),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: item.color.withValues(alpha: 0.65),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'KERALA PSC SECRET CODE ${widget.day}',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 10.5,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.code,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.topic,
                    style: GoogleFonts.outfit(
                      color: item.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.breakdown,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '📌 ${item.exampleMl}',
                    style: GoogleFonts.inter(
                      color: Colors.lightBlueAccent,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '💡 ${item.tipMl}',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFFFFC00),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              '⚡ Try This PSC Code (10 Practice MCQs)',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(drills.length, (qIdx) {
              final d = drills[qIdx];
              final picked = _answers[qIdx];
              final answered = picked != null;
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF13192B),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.q,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(d.opts.length, (optIdx) {
                      final isSel = picked == optIdx;
                      final isCorr = optIdx == d.ans;
                      Color bCol = Colors.white12;
                      Color bg = const Color(0xFF1A2238);
                      if (answered) {
                        if (isCorr) {
                          bCol = Colors.greenAccent;
                          bg = Colors.green.withValues(alpha: 0.22);
                        } else if (isSel) {
                          bCol = Colors.redAccent;
                          bg = Colors.red.withValues(alpha: 0.22);
                        }
                      }
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _answers[qIdx] = optIdx);
                        },
                        child: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: bCol),
                          ),
                          child: Text(
                            d.opts[optIdx],
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              );
            }),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF14192B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  const Text('👑', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Unlock All 21 PSC Memory Codes Immediately (No Ads)',
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SubscriptionPage(),
                        ),
                      );
                    },
                    child: Text(
                      'VIP',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 📄 PDF-Style 21-Day PSC Syllabus & Secret Memory Map
class PocketPsc21DaySyllabusPage extends StatelessWidget {
  const PocketPsc21DaySyllabusPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const PocketPsc21DaySyllabusPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '📄 Syllabus & Secret Map',
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w900,
            fontSize: 16,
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
                        'PSC PDF SYLLABUS',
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
                  '21 Days Kerala PSC Crash Plan',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF0F172A),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ഓരോ ദിവസവും പഠിക്കേണ്ട പിഎസ്‌സി ടോപ്പിക്കുകളും, Memory Code ഏത് സ്റ്റെപ്പിന് ശേഷമാണെന്നും താഴെ കാണാം.',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF475569),
                    fontSize: 12,
                  ),
                ),
                const Divider(height: 22, color: Color(0xFFCBD5E1)),
                ...Psc21DayMemoryCodes.allCodes.map((item) {
                  final secretStep =
                      Psc21DayMemoryCodes.secretCodeStepForDay(item.day);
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
                                '🔐 PSC Code ${item.day} → After Step $secretStep',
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
                          item.topic,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF0F172A),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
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
                'You Have Mastered PSC Core! (21-Day Crash Plan Complete)',
            finishSubMl:
                'അഭിനന്ദനങ്ങൾ! 21 ദിവസം കൊണ്ട് പിഎസ്‌സി കോർ സിലബസ് പഠിച്ചു കഴിഞ്ഞു. ഇനി റാങ്ക് ലിസ്റ്റിൽ ഒന്നാമതെത്താനുള്ള Expert Learning & PYQ Mastery (Days 22–90) ഘട്ടമാണ്!',
            trackTitle: 'Kerala PSC',
            phases: [
              ExpertLearningPhase(
                dayRange: 'DAYS 22–30',
                milestoneTag: 'Day 30 Milestone',
                title: 'Kerala Renaissance, History & SCERT Foundation',
                outcome:
                    'Master Navodhanam leaders, Travancore/Cochin milestones & SCERT 5–10 core chapters',
                secretNote: '200+ PYQ Drills',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 31–45',
                milestoneTag: 'Day 45 Checkpoint',
                title: 'Indian Constitution, Articles, Amendments & Governance',
                outcome:
                    'Remember Fundamental Rights, Schedules, Panchayati Raj & Supreme Court judgements',
                secretNote: 'Polity Memory Vault',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 46–60',
                milestoneTag: 'Day 60 Milestone',
                title: 'Geography, Science, IT & Malayalam/English Grammar Speed',
                outcome:
                    'Solve Maths shortcuts, Physics/Biology facts & Malayalam grammar in under 20s',
                secretNote: 'Speed Rank Booster',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 61–75',
                milestoneTag: 'Day 75 Milestone',
                title: 'LDC / LGS / Degree Level Previous Year Question Marathons',
                outcome:
                    'Attempt full-length statement-based PSC questions & eliminate negative marks',
                secretNote: 'Rank-Maker PYQs',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 76–90',
                milestoneTag: 'Day 90 Mastery',
                title: 'Current Affairs, Full Mock Tests & Top-Rank Grand Finale',
                outcome:
                    'Complete 90-Day PSC Mastery Certificate & Top Rank Readiness',
                secretNote: '90-Day Rank Certificate',
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF312E81), Color(0xFF1E1B4B)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFFFFD700).withValues(alpha: 0.7),
                width: 1.4,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '👑 PoketMates PSC VIP Benefits',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '• 🚫 Zero Ads — പരസ്യങ്ങളില്ലാതെ പഠിക്കാം\n'
                  '• 🔓 All 21 PSC Memory Codes Unlocked Immediately\n'
                  '• 📚 Full 20,000+ Offline PSC Questions Access',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SubscriptionPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.workspace_premium_rounded, size: 19),
                    label: Text(
                      'Upgrade to VIP (No Ads + All 21 Codes)',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
