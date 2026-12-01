import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_90day_curriculum_data.dart';

class PscExamItem {
  final String id;
  final String title;
  final String titleMl;
  final String category;
  final String levelTag;
  final String syllabusFocus;
  final String icon;

  const PscExamItem({
    required this.id,
    required this.title,
    this.titleMl = '',
    required this.category,
    required this.levelTag,
    required this.syllabusFocus,
    this.icon = '📘',
  });
}

class PscExamCategory {
  final String id;
  final String title;
  final String titleMl;
  final String icon;
  final List<PscExamItem> exams;

  const PscExamCategory({
    required this.id,
    required this.title,
    required this.titleMl,
    required this.icon,
    required this.exams,
  });
}

/// 🏆 Validated Kerala PSC, Teaching, Bank, Devaswom, Driver, SSC & RRB Exam Catalog
class PocketPscExamCatalog {
  PocketPscExamCatalog._();

  static const PscExamItem defaultExam = PscExamItem(
    id: 'ldc_mains',
    title: 'LDC (Lower Division Clerk)',
    titleMl: 'എൽ.ഡി.സി (ക്ലർക്ക്)',
    category: '10th Level',
    levelTag: '10th Level',
    syllabusFocus: 'Kerala History, Constitution, Science, Maths & English',
    icon: '📝',
  );

  static final ValueNotifier<PscExamItem> activeExamNotifier =
      ValueNotifier<PscExamItem>(defaultExam);

  static PscExamItem get currentExam => activeExamNotifier.value;

  static const List<PscExamCategory> categories = [
    PscExamCategory(
      id: '7th_level',
      title: '7th Level (LGS)',
      titleMl: '7th ലെവൽ (LGS)',
      icon: '📗',
      exams: [
        PscExamItem(
          id: 'lgs_common',
          title: 'Last Grade Servants (LGS)',
          category: '7th Level',
          levelTag: '7th Level',
          syllabusFocus: 'Kerala GK, Simple Science, Current Affairs & Maths',
          icon: '📗',
        ),
        PscExamItem(
          id: 'lgs_company_board',
          title: 'LGS Company / Board',
          category: '7th Level',
          levelTag: '7th Level',
          syllabusFocus: 'Company/Board LGS GK, Arithmetic & Kerala Facts',
          icon: '🏢',
        ),
        PscExamItem(
          id: 'univ_lgs_prelims',
          title: 'University LGS Prelims',
          category: '7th Level',
          levelTag: '7th Level',
          syllabusFocus: 'University LGS Prelims GK, Science & Mental Ability',
          icon: '🎓',
        ),
        PscExamItem(
          id: 'univ_lgs_mains',
          title: 'University LGS Mains',
          category: '7th Level',
          levelTag: '7th Level',
          syllabusFocus: 'University LGS Mains Rank-Maker GK & Maths',
          icon: '🎓',
        ),
        PscExamItem(
          id: 'asst_salesman_mains',
          title: 'Assistant Salesman Mains',
          category: '7th Level',
          levelTag: '7th Level',
          syllabusFocus: 'Supplyco / Civil Supplies GK, Simple Maths & Civics',
          icon: '🛒',
        ),
        PscExamItem(
          id: 'bevco_ldc',
          title: 'BEVCO LDC / Salesman',
          category: '7th Level',
          levelTag: '7th Level',
          syllabusFocus: 'BEVCO GK, Basic Arithmetic & Kerala Renaissance',
          icon: '🏬',
        ),
      ],
    ),
    PscExamCategory(
      id: '10th_level',
      title: '10th Level (SSLC)',
      titleMl: '10th ലെവൽ (SSLC)',
      icon: '📘',
      exams: [
        defaultExam,
        PscExamItem(
          id: 'tenth_prelims_2026',
          title: '10th Prelims 2026',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: '10th Prelims Common GK, India, Kerala & Simple Maths',
          icon: '📅',
        ),
        PscExamItem(
          id: 'tenth_mains',
          title: '10th Mains (Common)',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: '10th Mains Detailed GK, English, Malayalam & Maths',
          icon: '📘',
        ),
        PscExamItem(
          id: 'ld_typist',
          title: 'LD Typist',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Computer Word Processing, Typing, English & GK',
          icon: '⌨️',
        ),
        PscExamItem(
          id: 'ca_grade_2',
          title: 'Confidential Assistant Gr II',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Office Procedures, English Grammar, Typing & GK',
          icon: '🗂️',
        ),
        PscExamItem(
          id: 'vfa',
          title: 'Village Field Assistant (VFA)',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Kerala Geography, Revenue Basics, GK & Maths',
          icon: '🌾',
        ),
        PscExamItem(
          id: 'veo',
          title: 'Village Extension Officer (VEO)',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Rural Development, Panchayati Raj, GK & Maths',
          icon: '🏡',
        ),
        PscExamItem(
          id: 'asst_prison_officer',
          title: 'Assistant Prison Officer',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Indian Constitution, Kerala GK, Science & Reasoning',
          icon: '🛡️',
        ),
        PscExamItem(
          id: 'lab_assistant',
          title: 'Lab Assistant',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Physics, Chemistry, Biology Basics & Kerala GK',
          icon: '🔬',
        ),
        PscExamItem(
          id: 'ldc_khadi_board',
          title: 'LDC Khadi Board',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Khadi Board LDC GK, English, Malayalam & Maths',
          icon: '🧵',
        ),
        PscExamItem(
          id: 'irb_constable',
          title: 'Police Constable / IRB',
          category: '10th Level',
          levelTag: '10th Level',
          syllabusFocus: 'Indian Penal Code Basics, Constitution, GK & Maths',
          icon: '🚓',
        ),
      ],
    ),
    PscExamCategory(
      id: 'plus_two',
      title: 'Plus Two (+2) Level',
      titleMl: 'പ്ലസ് ടു (+2) ലെവൽ',
      icon: '📙',
      exams: [
        PscExamItem(
          id: 'cpo',
          title: 'Civil Police Officer (CPO)',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: 'Police Special Topics, Constitution, GK, Maths & English',
          icon: '👮',
        ),
        PscExamItem(
          id: 'wcpo',
          title: 'Women Civil Police Officer (WCPO)',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: 'WCPO Special Laws, Constitution, GK & Reasoning',
          icon: '👮‍♀️',
        ),
        PscExamItem(
          id: 'mission_khaki',
          title: 'Mission Khaki (Police Special)',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: 'Uniformed Forces PYQs, Indian Polity & Fitness GK',
          icon: '🎖️',
        ),
        PscExamItem(
          id: 'fireman_rescue',
          title: 'Fireman / Firewoman',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: 'Fire & Rescue Science, First Aid, Physics & GK',
          icon: '🚒',
        ),
        PscExamItem(
          id: 'ceo',
          title: 'Civil Excise Officer (CEO)',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: 'Abkari Act Basics, Constitution, Kerala GK & Maths',
          icon: '⚖️',
        ),
        PscExamItem(
          id: 'bfo',
          title: 'Beat Forest Officer (BFO)',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: 'Kerala Forests, Wildlife, Ecology, GK & Maths',
          icon: '🌲',
        ),
        PscExamItem(
          id: 'plus_two_common',
          title: 'Plus Two Prelims & Mains',
          category: 'Plus Two (+2)',
          levelTag: '+2 Level',
          syllabusFocus: '+2 Common Syllabus: History, Economy, Polity & Maths',
          icon: '📙',
        ),
      ],
    ),
    PscExamCategory(
      id: 'degree_level',
      title: 'Degree Level',
      titleMl: 'ഡിഗ്രി ലെവൽ',
      icon: '🎓',
      exams: [
        PscExamItem(
          id: 'degree_prelims_2026',
          title: 'Degree Prelims 2026 (Mal / Eng)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Degree Prelims: Polity, Economy, Geography, Science & CA',
          icon: '🎓',
        ),
        PscExamItem(
          id: 'degree_mains',
          title: 'Degree Mains (Common)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Degree Mains Analytical GK, IT, English & Reasoning',
          icon: '🏛️',
        ),
        PscExamItem(
          id: 'sec_asst_prelims',
          title: 'Secretariat Assistant Prelims',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Secretariat Prelims: Polity, History, Economy & CA',
          icon: '🏛️',
        ),
        PscExamItem(
          id: 'sec_asst_mains',
          title: 'Secretariat Assistant Mains (I & II)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Secretariat Mains Paper I & II: Constitution, IT & English',
          icon: '📜',
        ),
        PscExamItem(
          id: 'univ_asst_prelims',
          title: 'University Assistant Prelims',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'University Asst Prelims (Malayalam / English)',
          icon: '🏫',
        ),
        PscExamItem(
          id: 'univ_asst_mains',
          title: 'University / Junior Asst Mains',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'University Asst Mains: Governance, Maths & English',
          icon: '🏫',
        ),
        PscExamItem(
          id: 'company_board_asst',
          title: 'Company / Board Asst (Prelims & Mains)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Company/Board Assistant Syllabus, Commerce & GK',
          icon: '🏢',
        ),
        PscExamItem(
          id: 'si_police_mains',
          title: 'Sub Inspector of Police (SI) Mains',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'SI Mains: IPC/BNS, CrPC/BNSS, Constitution & Mental Ability',
          icon: '⭐',
        ),
        PscExamItem(
          id: 'excise_inspector_prelims',
          title: 'Excise Inspector Prelims',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Excise Inspector: Polity, Economy, Science & Reasoning',
          icon: '🎖️',
        ),
        PscExamItem(
          id: 'lsgs_mains',
          title: 'LSGS Mains (Paper I & II)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Kerala Panchayat Raj Act, Local Governance & GK',
          icon: '🏘️',
        ),
        PscExamItem(
          id: 'kat_asst_prelims',
          title: 'KAT Assistant Prelims',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Kerala Administrative Tribunal Asst: Polity & English',
          icon: '⚖️',
        ),
        PscExamItem(
          id: 'sbcid',
          title: 'SBCID Assistant (Mal / Eng)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'Special Branch CID: Intelligence, Polity & Reasoning',
          icon: '🕵️',
        ),
        PscExamItem(
          id: 'kas',
          title: 'KAS (Kerala Administrative Service)',
          category: 'Degree Level',
          levelTag: 'Degree',
          syllabusFocus: 'KAS Prelims & Mains: Analytical Polity, Economy & Ethics',
          icon: '👑',
        ),
      ],
    ),
    PscExamCategory(
      id: 'teaching',
      title: 'Teaching (KTET / LP-UP / HSA)',
      titleMl: 'ടീച്ചിംഗ് (KTET / LP-UP / HSA)',
      icon: '👩‍🏫',
      exams: [
        PscExamItem(
          id: 'ktet_1',
          title: 'KTET Category I (LP)',
          category: 'Teaching',
          levelTag: 'KTET I',
          syllabusFocus: 'Child Psychology, Pedagogy, Malayalam, English & Maths',
          icon: '🧒',
        ),
        PscExamItem(
          id: 'ktet_2_sci_math',
          title: 'KTET Category II (Science & Maths)',
          category: 'Teaching',
          levelTag: 'KTET II',
          syllabusFocus: 'UP Pedagogy, Science & Mathematics Methodology',
          icon: '🔬',
        ),
        PscExamItem(
          id: 'ktet_2_social',
          title: 'KTET Category II (Social Science)',
          category: 'Teaching',
          levelTag: 'KTET II',
          syllabusFocus: 'UP Pedagogy, History, Geography & Civics',
          icon: '🌍',
        ),
        PscExamItem(
          id: 'ktet_3_nat_sci',
          title: 'KTET III Natural Science',
          category: 'Teaching',
          levelTag: 'KTET III',
          syllabusFocus: 'Adolescent Psychology, Botany, Zoology & Pedagogy',
          icon: '🌿',
        ),
        PscExamItem(
          id: 'ktet_3_phy_sci',
          title: 'KTET III Physical Science',
          category: 'Teaching',
          levelTag: 'KTET III',
          syllabusFocus: 'Adolescent Psychology, Physics, Chemistry & Pedagogy',
          icon: '⚛️',
        ),
        PscExamItem(
          id: 'ktet_3_social',
          title: 'KTET III Social Science',
          category: 'Teaching',
          levelTag: 'KTET III',
          syllabusFocus: 'HS Pedagogy, World & Indian History, Economics',
          icon: '🗺️',
        ),
        PscExamItem(
          id: 'ktet_3_math',
          title: 'KTET III Mathematics',
          category: 'Teaching',
          levelTag: 'KTET III',
          syllabusFocus: 'HS Pedagogy, Algebra, Geometry, Trigonometry & Calculus',
          icon: '📐',
        ),
        PscExamItem(
          id: 'ktet_3_mal',
          title: 'KTET III Malayalam',
          category: 'Teaching',
          levelTag: 'KTET III',
          syllabusFocus: 'Malayalam Sahithyam, Grammar & Teaching Methodology',
          icon: '✍️',
        ),
        PscExamItem(
          id: 'ktet_3_eng',
          title: 'KTET III English',
          category: 'Teaching',
          levelTag: 'KTET III',
          syllabusFocus: 'English Literature, Phonetics, Grammar & Pedagogy',
          icon: '📖',
        ),
        PscExamItem(
          id: 'lp_up_asst',
          title: 'LP & UP School Assistant',
          category: 'Teaching',
          levelTag: 'LPSA / UPSA',
          syllabusFocus: 'SCERT Textbooks, Pedagogy, Kerala Renaissance & GK',
          icon: '🏫',
        ),
        PscExamItem(
          id: 'hsa_nat_sci',
          title: 'HSA Natural Science',
          category: 'Teaching',
          levelTag: 'HSA',
          syllabusFocus: 'High School Biology, Research Methodology & GK',
          icon: '🧬',
        ),
        PscExamItem(
          id: 'hsa_phy_sci',
          title: 'HSA Physical Science',
          category: 'Teaching',
          levelTag: 'HSA',
          syllabusFocus: 'High School Physics, Chemistry, Pedagogy & GK',
          icon: '🧪',
        ),
        PscExamItem(
          id: 'hsa_social',
          title: 'HSA Social Science',
          category: 'Teaching',
          levelTag: 'HSA',
          syllabusFocus: 'High School History, Polity, Economics & Pedagogy',
          icon: '🏛️',
        ),
        PscExamItem(
          id: 'hsa_mal',
          title: 'HSA Malayalam',
          category: 'Teaching',
          levelTag: 'HSA',
          syllabusFocus: 'Malayalam Sahithya Charithram, Vyakaranam & GK',
          icon: '📜',
        ),
        PscExamItem(
          id: 'hsa_eng',
          title: 'HSA English',
          category: 'Teaching',
          levelTag: 'HSA',
          syllabusFocus: 'British/Indian Literature, Linguistics & Pedagogy',
          icon: '📚',
        ),
        PscExamItem(
          id: 'hsa_math',
          title: 'HSA Mathematics',
          category: 'Teaching',
          levelTag: 'HSA',
          syllabusFocus: 'Higher Mathematics, Statistics, Pedagogy & GK',
          icon: '➗',
        ),
      ],
    ),
    PscExamCategory(
      id: 'high_court',
      title: 'High Court Exams',
      titleMl: 'ഹൈക്കോടതി പരീക്ഷകൾ',
      icon: '⚖️',
      exams: [
        PscExamItem(
          id: 'hc_assistant',
          title: 'High Court Assistant',
          category: 'High Court',
          levelTag: 'High Court',
          syllabusFocus: 'General English, GK, Reasoning & Constitutional Law',
          icon: '⚖️',
        ),
        PscExamItem(
          id: 'hc_oa',
          title: 'High Court Office Attendant',
          category: 'High Court',
          levelTag: 'High Court',
          syllabusFocus: 'Basic GK, Kerala Facts, Current Affairs & Arithmetic',
          icon: '🏛️',
        ),
      ],
    ),
    PscExamCategory(
      id: 'kerala_bank',
      title: 'Kerala Bank & Co-operative',
      titleMl: 'കേരള ബാങ്ക് & സഹകരണ',
      icon: '🏦',
      exams: [
        PscExamItem(
          id: 'kb_oa',
          title: 'Kerala Bank Office Attendant',
          category: 'Kerala Bank',
          levelTag: 'Bank',
          syllabusFocus: 'Banking Basics, Kerala GK & Simple Arithmetic',
          icon: '🏦',
        ),
        PscExamItem(
          id: 'kb_clerk_cashier',
          title: 'Kerala Bank Clerk / Cashier',
          category: 'Kerala Bank',
          levelTag: 'Bank',
          syllabusFocus: 'Co-operative Act, Banking Awareness, Maths & English',
          icon: '💳',
        ),
        PscExamItem(
          id: 'kb_asst_mgr',
          title: 'Kerala Bank Assistant Manager',
          category: 'Kerala Bank',
          levelTag: 'Bank',
          syllabusFocus: 'Banking Law, Accountancy, Quantitative Aptitude & CA',
          icon: '💼',
        ),
        PscExamItem(
          id: 'cseb_jr_clerk',
          title: 'CSEB Junior Clerk & Cashier',
          category: 'Kerala Bank',
          levelTag: 'Co-op',
          syllabusFocus: 'Co-operative Societies Act, Banking, IT & GK',
          icon: '🧾',
        ),
      ],
    ),
    PscExamCategory(
      id: 'devaswom',
      title: 'Devaswom Board',
      titleMl: 'ദേവസ്വം ബോർഡ്',
      icon: '🛕',
      exams: [
        PscExamItem(
          id: 'devaswom_oa_peon',
          title: 'Devaswom OA / Peon',
          category: 'Devaswom',
          levelTag: 'Devaswom',
          syllabusFocus: 'Temple Culture, Kerala History, GK & Simple Maths',
          icon: '🛕',
        ),
        PscExamItem(
          id: 'devaswom_room_boy',
          title: 'Devaswom Strong Room / Room Boy',
          category: 'Devaswom',
          levelTag: 'Devaswom',
          syllabusFocus: 'Devaswom GK, Kerala Heritage & Basic Arithmetic',
          icon: '🔔',
        ),
        PscExamItem(
          id: 'devaswom_ld_typist',
          title: 'Devaswom LD Typist',
          category: 'Devaswom',
          levelTag: 'Devaswom',
          syllabusFocus: 'Computer Typing, English, Malayalam & Devaswom GK',
          icon: '⌨️',
        ),
        PscExamItem(
          id: 'devaswom_ldc',
          title: 'Devaswom LDC',
          category: 'Devaswom',
          levelTag: 'Devaswom',
          syllabusFocus: 'Devaswom LDC: Kerala GK, Temple Heritage, Maths & Eng',
          icon: '📝',
        ),
      ],
    ),
    PscExamCategory(
      id: 'driver',
      title: 'Driver Vacancies',
      titleMl: 'ഡ്രൈവർ പരീക്ഷകൾ',
      icon: '🚐',
      exams: [
        PscExamItem(
          id: 'driver_civil',
          title: 'Driver (Civil / Common)',
          category: 'Driver',
          levelTag: 'Driver',
          syllabusFocus: 'Motor Vehicles Act, Traffic Signs, First Aid & GK',
          icon: '🚐',
        ),
        PscExamItem(
          id: 'driver_police',
          title: 'Police Driver',
          category: 'Driver',
          levelTag: 'Driver',
          syllabusFocus: 'Traffic Rules, Automobile Mechanics & Kerala Police GK',
          icon: '🚓',
        ),
        PscExamItem(
          id: 'driver_forest',
          title: 'Forest Driver',
          category: 'Driver',
          levelTag: 'Driver',
          syllabusFocus: 'Forest Rules, Vehicle Maintenance & Wildlife GK',
          icon: '🚙',
        ),
        PscExamItem(
          id: 'driver_fireman',
          title: 'Fireman Driver',
          category: 'Driver',
          levelTag: 'Driver',
          syllabusFocus: 'Heavy Vehicle Rules, Fire Pump Mechanics & GK',
          icon: '🚒',
        ),
        PscExamItem(
          id: 'driver_prison',
          title: 'Asst Prison Officer Driver',
          category: 'Driver',
          levelTag: 'Driver',
          syllabusFocus: 'Motor Vehicles Act, Traffic Signals & Basic GK',
          icon: '🛡️',
        ),
      ],
    ),
    PscExamCategory(
      id: 'ssc_rrb',
      title: 'SSC & RRB (Central)',
      titleMl: 'SSC & RRB കേന്ദ്ര പരീക്ഷകൾ',
      icon: '🚆',
      exams: [
        PscExamItem(
          id: 'rrb_alp_cbt1',
          title: 'RRB ALP CBT 1',
          category: 'SSC & RRB',
          levelTag: 'RRB',
          syllabusFocus: 'Maths, General Intelligence, General Science & CA',
          icon: '🚆',
        ),
        PscExamItem(
          id: 'rrb_ntpc',
          title: 'RRB NTPC',
          category: 'SSC & RRB',
          levelTag: 'RRB',
          syllabusFocus: 'General Awareness, Quantitative Aptitude & Reasoning',
          icon: '🚄',
        ),
        PscExamItem(
          id: 'rrb_group_d',
          title: 'RRB Group D (Mal / Eng)',
          category: 'SSC & RRB',
          levelTag: 'RRB',
          syllabusFocus: 'NCERT Science, Maths, Reasoning & Current Affairs',
          icon: '🚂',
        ),
        PscExamItem(
          id: 'ssc_gd',
          title: 'SSC GD Constable',
          category: 'SSC & RRB',
          levelTag: 'SSC',
          syllabusFocus: 'Elementary Maths, Reasoning, GK & English/Hindi',
          icon: '🪖',
        ),
        PscExamItem(
          id: 'ssc_cgl',
          title: 'SSC CGL',
          category: 'SSC & RRB',
          levelTag: 'SSC',
          syllabusFocus: 'Tier I & II Quant, English Comprehension, Reasoning & GS',
          icon: '🏆',
        ),
        PscExamItem(
          id: 'ssc_chsl',
          title: 'SSC CHSL',
          category: 'SSC & RRB',
          levelTag: 'SSC',
          syllabusFocus: '10+2 Quant, Reasoning, English & General Awareness',
          icon: '📋',
        ),
        PscExamItem(
          id: 'ssc_mts',
          title: 'SSC MTS',
          category: 'SSC & RRB',
          levelTag: 'SSC',
          syllabusFocus: 'Numerical Ability, Reasoning, General Awareness & Eng',
          icon: '📑',
        ),
      ],
    ),
    PscExamCategory(
      id: 'foundation_scert',
      title: 'Foundation & SCERT',
      titleMl: 'SCERT & ഫൗണ്ടേഷൻ',
      icon: '📚',
      exams: [
        PscExamItem(
          id: 'scert_foundation',
          title: 'SCERT Textbook Foundation',
          category: 'Foundation',
          levelTag: 'SCERT',
          syllabusFocus: 'Class 5–10 SCERT Social, Science & Kerala Basics',
          icon: '📚',
        ),
        PscExamItem(
          id: 'eng_foundation',
          title: 'PSC English Foundation',
          category: 'Foundation',
          levelTag: 'Foundation',
          syllabusFocus: 'Tenses, Prepositions, Active/Passive, Idioms & Vocab',
          icon: '🔤',
        ),
        PscExamItem(
          id: 'math_foundation',
          title: 'PSC Maths & Mental Ability',
          category: 'Foundation',
          levelTag: 'Foundation',
          syllabusFocus: 'Percentage, Ratio, Time & Work, Age & Number Series',
          icon: '🧮',
        ),
      ],
    ),
  ];

  static List<PscExamItem> get allExams =>
      categories.expand((c) => c.exams).toList();

  static PscExamItem findById(String? id) {
    if (id == null || id.isEmpty) return defaultExam;
    for (final cat in categories) {
      for (final ex in cat.exams) {
        if (ex.id == id) return ex;
      }
    }
    return defaultExam;
  }

  static Future<void> init({String? userId}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String uid = userId ?? '';
      if (uid.isEmpty) {
        try {
          uid = SupaFlow.client.auth.currentUser?.id ?? '';
        } catch (_) {}
      }
      final savedId = uid.isNotEmpty
          ? prefs.getString('pm_psc_selected_exam_$uid')
          : prefs.getString('pm_psc_selected_exam_guest');
      if (savedId != null && savedId.isNotEmpty) {
        activeExamNotifier.value = findById(savedId);
      }
    } catch (_) {}
  }

  static Future<void> setSelectedExam(PscExamItem exam,
      {String? userId}) async {
    activeExamNotifier.value = exam;
    try {
      final prefs = await SharedPreferences.getInstance();
      String uid = userId ?? '';
      if (uid.isEmpty) {
        try {
          uid = SupaFlow.client.auth.currentUser?.id ?? '';
        } catch (_) {}
      }
      if (uid.isNotEmpty) {
        await prefs.setString('pm_psc_selected_exam_$uid', exam.id);
      }
      await prefs.setString('pm_psc_selected_exam_guest', exam.id);
    } catch (_) {}
  }

  /// Adapts the 90-day challenge title & phase syllabus to the user's selected exam
  static String getDayTitleForExam(int day, PscExamItem exam) {
    final d = day.clamp(1, 90);
    final cat = exam.category;
    if (cat == 'Teaching') {
      if (d <= 20) return 'Day $d • ${exam.levelTag}: ശിശുമനഃശാസ്ത്രവും അധ്യാപനവും (Pedagogy)';
      if (d <= 45) return 'Day $d • ${exam.levelTag}: വിഷയാധിഷ്ഠിത പഠനം (Subject)';
      if (d <= 70) return 'Day $d • ${exam.levelTag}: SCERT & മെത്തഡോളജി';
      return 'Day $d • ${exam.title} PYQ & മോക്ക് ടെസ്റ്റ്';
    }
    if (cat == 'Driver') {
      if (d <= 25) return 'Day $d • മോട്ടോർ വാഹന നിയമം & ട്രാഫിക്';
      if (d <= 50) return 'Day $d • വാഹന മെക്കാനിക്സ് & പരിപാലനം';
      if (d <= 75) return 'Day $d • പ്രഥമശുശ്രൂഷ & റോഡ് സുരക്ഷ';
      return 'Day $d • ${exam.title} PYQ & GK';
    }
    if (cat == 'SSC & RRB') {
      if (d <= 25) return 'Day $d • ക്വാണ്ടിറ്റേറ്റീവ് ആപ്റ്റിറ്റ്യൂഡ് (Maths)';
      if (d <= 50) return 'Day $d • റീസണിംഗ് & മെന്റൽ എബിലിറ്റി';
      if (d <= 75) return 'Day $d • NCERT സയൻസ് & ജനറൽ സ്റ്റഡീസ്';
      return 'Day $d • ${exam.title} CBT മോക്ക്';
    }
    if (cat == 'Kerala Bank') {
      if (d <= 25) return 'Day $d • സഹകരണ നിയമം 1969 (Co-op Act)';
      if (d <= 50) return 'Day $d • ബാങ്കിംഗ് & അക്കൗണ്ടൻസി';
      if (d <= 75) return 'Day $d • കേരള GK, കമ്പ്യൂട്ടർ & ഇംഗ്ലീഷ്';
      return 'Day $d • ${exam.title} റാങ്ക് മേക്കർ';
    }
    if (cat == 'Devaswom') {
      if (d <= 25) return 'Day $d • ക്ഷേത്ര സംസ്കാരവും കേരള ചരിത്രവും';
      if (d <= 50) return 'Day $d • കേരള നവോത്ഥാനവും ഭരണഘടനയും';
      if (d <= 75) return 'Day $d • കണക്ക്, ഇംഗ്ലീഷ് & മലയാളം';
      return 'Day $d • ${exam.title} PYQ സ്പ്രിന്റ്';
    }
    if (cat == 'Degree Level' || cat == 'High Court') {
      if (d <= 25) return 'Day $d • ${exam.levelTag}: ഭരണഘടന & പോളിറ്റി';
      if (d <= 50) return 'Day $d • ${exam.levelTag}: ഇക്കണോമിക്സ്, ജോഗ്രഫി & IT';
      if (d <= 75) return 'Day $d • ${exam.levelTag}: സയൻസ്, ഇംഗ്ലീഷ് & റീസണിംഗ്';
      return 'Day $d • ${exam.title} മെയിൻസ് റാങ്ക് മേക്കർ';
    }
    if (d <= 20) return 'Day $d • ${exam.levelTag}: കേരള നവോത്ഥാനം & ചരിത്രം';
    if (d <= 40) return 'Day $d • ${exam.levelTag}: ഇന്ത്യൻ ചരിത്രം & ഭരണഘടന';
    if (d <= 60) return 'Day $d • ${exam.levelTag}: ഭൂമിശാസ്ത്രം & സയൻസ്';
    if (d <= 75) return 'Day $d • ${exam.levelTag}: കണക്ക് & ഇംഗ്ലീഷ്';
    return 'Day $d • ${exam.title} PYQ റാങ്ക് മേക്കർ';
  }

  /// Exam-specific bonus drill items so each category/exam feels tailored
  static List<PscFactItem> getExamTailoredFacts(PscExamItem exam) {
    final cat = exam.category;
    if (cat == 'Teaching') {
      return const [
        PscFactItem(
          title: 'Jean Piaget Cognitive Stages',
          factMl:
              'പിയാഷെയുടെ വൈജ്ഞാനിക വികാസ ഘട്ടങ്ങളിൽ Concrete Operational Stage 7 മുതൽ 11 വയസ്സ് വരെയാണ്.',
          prompt: 'Which stage of Piaget covers ages 7–11 years?',
          answer: 'Concrete Operational Stage',
          options: [
            'Sensorimotor Stage',
            'Preoperational Stage',
            'Concrete Operational Stage',
            'Formal Operational Stage',
          ],
          tipMl: 'Sensorimotor (0-2), Preoperational (2-7), Concrete (7-11), Formal (11+).',
        ),
        PscFactItem(
          title: 'Vygotsky & ZPD',
          factMl:
              'വൈഗോട്സ്കിയുടെ സാമൂഹിക-സാംസ്കാരിക സിദ്ധാന്തത്തിലെ പ്രധാന ആശയമാണ് Zone of Proximal Development (ZPD).',
          prompt: 'Who introduced the concept of Zone of Proximal Development (ZPD)?',
          answer: 'Lev Vygotsky',
          options: ['Jean Piaget', 'Lev Vygotsky', 'B.F. Skinner', 'Noam Chomsky'],
          tipMl: 'Scaffolding & ZPD എന്നിവ വൈഗോട്സ്കിയുമായി ബന്ധപ്പെട്ടിരിക്കുന്നു.',
        ),
      ];
    }
    if (cat == 'Driver') {
      return const [
        PscFactItem(
          title: 'Motor Vehicles Act 1988',
          factMl:
              'ഇന്ത്യയിലെ മോട്ടോർ വാഹന നിയമം (Motor Vehicles Act) നിലവിൽ വന്നത് 1988-ൽ ആണ് (ഭേദഗതി 2019).',
          prompt: 'In which year was the Indian Motor Vehicles Act enacted?',
          answer: '1988',
          options: ['1982', '1988', '1994', '2000'],
          tipMl: 'Mandatory signs are circular; Cautionary signs are triangular.',
        ),
      ];
    }
    if (cat == 'SSC & RRB') {
      return const [
        PscFactItem(
          title: 'Indian Railways Zones',
          factMl:
              'ദക്ഷിണ റെയിൽവേയുടെ (Southern Railway) ആസ്ഥാനം ചെന്നൈ ആണ്; കേരളം ഇതിന്റെ ഭാഗമാണ്.',
          prompt: 'Where is the headquarters of Southern Railway located?',
          answer: 'Chennai',
          options: ['Secunderabad', 'Chennai', 'Bengaluru', 'Hubballi'],
          tipMl: 'Palakkad & Thiruvananthapuram divisions are under Southern Railway.',
        ),
      ];
    }
    if (cat == 'Degree Level' || cat == 'High Court') {
      return const [
        PscFactItem(
          title: 'Basic Structure Doctrine',
          factMl:
              'ഭരണഘടനയുടെ അടിസ്ഥാന ഘടന (Basic Structure) മാറ്റാനാവില്ലെന്ന് സുപ്രീം കോടതി വിധിച്ചത് 1973-ലെ കേശവാനന്ദ ഭാരതി കേസിലാണ്.',
          prompt: 'Which landmark Supreme Court case established the Basic Structure Doctrine?',
          answer: 'Kesavananda Bharati Case (1973)',
          options: [
            'Golaknath Case (1967)',
            'Kesavananda Bharati Case (1973)',
            'Minerva Mills Case (1980)',
            'Maneka Gandhi Case (1978)',
          ],
          tipMl: '13-judge bench verdict on 24 April 1973.',
        ),
      ];
    }
    if (cat == 'Kerala Bank' || cat == 'Devaswom') {
      return const [
        PscFactItem(
          title: 'Kerala Co-operative Societies Act',
          factMl:
              'കേരള സഹകരണ സംഘം നിയമം (Kerala Co-operative Societies Act) പാസാക്കിയത് 1969-ലാണ്.',
          prompt: 'In which year was the Kerala Co-operative Societies Act enacted?',
          answer: '1969',
          options: ['1956', '1969', '1972', '1980'],
          tipMl: 'Kerala Bank was formed by merging 13 District Co-op Banks with KSCB in 2019.',
        ),
      ];
    }
    // Default (7th, 10th, +2, Foundation)
    return [
      PscFactItem(
        title: '${exam.title} Core Focus',
        factMl:
            '${exam.title} പരീക്ഷയ്ക്കായി പ്രധാനമായും പഠിക്കേണ്ടത്: ${exam.syllabusFocus}.',
        prompt: 'Which Kerala Renaissance leader founded SNDP Yogam in 1903?',
        answer: 'Sree Narayana Guru',
        options: [
          'Chattampi Swamikal',
          'Sree Narayana Guru',
          'Ayyankali',
          'Mannathu Padmanabhan',
        ],
        tipMl: '1903 മേയ് 15-ന് SNDP യോഗം സ്ഥാപിതമായി.',
      ),
    ];
  }
}
