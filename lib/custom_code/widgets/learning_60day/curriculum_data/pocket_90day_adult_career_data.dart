import 'pocket_90day_prepositions_visual_data.dart';

enum AdultCareerStepMode {
  emailLab, // Step 7: Professional Email & WhatsApp Lab
  listeningQuiz, // Step 8: Listening Comprehension
  interviewHr, // Step 9: Interview & HR Q&A Builder
  prepositionsPhrasal, // Step 10: Prepositions & Phrasal Verbs Lab
  commonMistakes, // Step 11: Common Mistakes Fixer (Malayalam -> English Trap)
  officeRoleplay, // Step 12: Real-Life Office / Client Voice Roleplay
}

class AdultCareerChallenge {
  final String title;
  final String contextMl;
  final String prompt;
  final String correctAnswer;
  final List<String> options;
  final String tip;

  const AdultCareerChallenge({
    required this.title,
    required this.contextMl,
    required this.prompt,
    required this.correctAnswer,
    required this.options,
    required this.tip,
  });
}

class Pocket90DayAdultCareerData {
  static List<AdultCareerChallenge> getChallenges({
    required int day,
    required AdultCareerStepMode mode,
  }) {
    final d = day.clamp(1, 90);
    switch (mode) {
      case AdultCareerStepMode.emailLab:
        return _buildUniquePair(d, _emailPoolA, _emailPoolB);
      case AdultCareerStepMode.listeningQuiz:
        return _buildUniqueQuad(d, _listeningPoolA, _listeningPoolB);
      case AdultCareerStepMode.interviewHr:
        return _buildUniquePair(d, _interviewPoolA, _interviewPoolB);
      case AdultCareerStepMode.prepositionsPhrasal:
        return _buildPrepositionsAndPhrasal(d);
      case AdultCareerStepMode.commonMistakes:
        return _buildUniquePair(d, _mistakesPoolA, _mistakesPoolB);
      case AdultCareerStepMode.officeRoleplay:
        return _buildUniqueQuad(d, _roleplayPoolA, _roleplayPoolB);
    }
  }

  /// Combines two independent coprime pools (e.g. 11 x 13 = 143 unique pairs)
  /// so no two days in Days 1..90 ever get the same 2-challenge set.
  static List<AdultCareerChallenge> _buildUniquePair(
    int day,
    List<AdultCareerChallenge> poolA,
    List<AdultCareerChallenge> poolB,
  ) {
    final idxA = (day - 1) % poolA.length;
    final idxB = ((day - 1) + ((day - 1) ~/ poolA.length)) % poolB.length;
    return [poolA[idxA], poolB[idxB]];
  }

  /// Returns 4 challenges (2 from poolA + 2 from poolB) for richer practice
  /// in Listening Studio and Client Reply.
  static List<AdultCareerChallenge> _buildUniqueQuad(
    int day,
    List<AdultCareerChallenge> poolA,
    List<AdultCareerChallenge> poolB,
  ) {
    final idxA = (day - 1) % poolA.length;
    final idxB = ((day - 1) + ((day - 1) ~/ poolA.length)) % poolB.length;
    return [
      poolA[idxA],
      poolB[idxB],
      poolA[(idxA + 1) % poolA.length],
      poolB[(idxB + 1) % poolB.length],
    ];
  }

  static List<AdultCareerChallenge> _buildPrepositionsAndPhrasal(int day) {
    final prepDay = Pocket90DayPrepositionsVisualData.getDataForDay(day);
    final firstPrep = prepDay.challenges.isNotEmpty
        ? prepDay.challenges.first
        : const PrepositionChallenge(
            targetPrep: 'on',
            prepLabelMl: 'മുകളിൽ / സമയത്ത്',
            sentence: 'The report is on the desk.',
            sentenceMl: 'റിപ്പോർട്ട് മേശയുടെ മുകളിലാണ്.',
            prompt: 'Choose the right preposition for the desk.',
            correctPosition: 'top',
            tip: 'Use "on" for surfaces and specific days.',
          );
    final prepItem = AdultCareerChallenge(
      title: 'Preposition: ${prepDay.theme}',
      contextMl: firstPrep.sentenceMl,
      prompt: firstPrep.sentence.replaceFirst(
        RegExp('\\b${RegExp.escape(firstPrep.targetPrep)}\\b',
            caseSensitive: false),
        '____',
      ),
      correctAnswer: firstPrep.targetPrep,
      options: _prepOptions(firstPrep.targetPrep),
      tip: firstPrep.tip,
    );
    final phrasal = _phrasalPool[(day - 1) % _phrasalPool.length];
    return [prepItem, phrasal];
  }

  static List<String> _prepOptions(String correct) {
    const all = ['in', 'on', 'at', 'under', 'beside', 'between', 'behind'];
    final res = <String>[correct];
    for (final p in all) {
      if (p.toLowerCase() != correct.toLowerCase() && res.length < 3) {
        res.add(p);
      }
    }
    res.sort();
    return res;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // STEP 7: Professional Email & WhatsApp Lab (11 x 13 = 143 unique pairs)
  // ─────────────────────────────────────────────────────────────────────────
  static const List<AdultCareerChallenge> _emailPoolA = [
    AdultCareerChallenge(
      title: 'Job Application Subject',
      contextMl: 'ജോലിക്ക് അപേക്ഷിക്കുമ്പോൾ ഏറ്റവും പ്രൊഫഷണൽ ആയ Email Subject ഏതാണ്?',
      prompt: 'Applying for Sales Executive role',
      correctAnswer: 'Application for Sales Executive – [Your Name]',
      options: [
        'Application for Sales Executive – [Your Name]',
        'Need job please check my resume',
        'Hi sir job application',
      ],
      tip: 'Always include the exact role title and your name in the subject.',
    ),
    AdultCareerChallenge(
      title: 'Sick Leave WhatsApp',
      contextMl: 'പനിയായതിനാൽ ഇന്ന് ഓഫീസിൽ വരാൻ കഴിയില്ലെന്ന് മാനേജരോട് എങ്ങനെ പറയാം?',
      prompt: 'Informing manager about sick leave professionally',
      correctAnswer:
          'Good morning, I am unwell today and will need to take sick leave. I will keep you updated.',
      options: [
        'Good morning, I am unwell today and will need to take sick leave. I will keep you updated.',
        'Today I am not coming fever.',
        'Leave today ok?',
      ],
      tip: 'Keep leave messages polite, clear, and early in the morning.',
    ),
    AdultCareerChallenge(
      title: 'Resume Attachment Line',
      contextMl: 'Email-ൽ Resume അറ്റാച്ച് ചെയ്തിട്ടുണ്ടെന്ന് മാന്യമായി എങ്ങനെ എഴുതാം?',
      prompt: 'Referring to your attached CV',
      correctAnswer: 'Please find my resume attached for your review.',
      options: [
        'Please find my resume attached for your review.',
        'See down my CV.',
        'I put my resume here check it.',
      ],
      tip: '"Please find attached..." is the gold standard in formal emails.',
    ),
    AdultCareerChallenge(
      title: 'Client Follow-Up',
      contextMl: 'ക്ലയന്റിന് മറുപടി കിട്ടാത്തപ്പോൾ മാന്യമായി ഓർമ്മിപ്പിക്കുന്നത് എങ്ങനെ?',
      prompt: 'Following up after 3 days with a client',
      correctAnswer:
          'Hi [Name], just following up on my previous email. Please let me know your thoughts.',
      options: [
        'Hi [Name], just following up on my previous email. Please let me know your thoughts.',
        'Why no reply for 3 days?',
        'Did you see or not?',
      ],
      tip: 'Polite follow-ups build trust without sounding pushy.',
    ),
    AdultCareerChallenge(
      title: 'Running Late Message',
      contextMl: 'മീറ്റിംഗിന് 10 മിനിറ്റ് ലേറ്റ് ആകുമ്പോൾ WhatsApp-ൽ എങ്ങനെ അറിയിക്കാം?',
      prompt: 'Informing team you are 10 minutes late',
      correctAnswer:
          'Apologies, I am stuck in traffic and will join in 10 minutes.',
      options: [
        'Apologies, I am stuck in traffic and will join in 10 minutes.',
        'Wait 10 mins traffic.',
        'Coming late today.',
      ],
      tip: 'Give an exact ETA (10 minutes) whenever you are delayed.',
    ),
    AdultCareerChallenge(
      title: 'Meeting Reschedule',
      contextMl: 'മീറ്റിംഗ് സമയം മാറ്റാൻ ആവശ്യപ്പെടുമ്പോൾ:',
      prompt: 'Requesting to move a 3 PM call to 4 PM',
      correctAnswer:
          'Would it be possible to reschedule our 3 PM call to 4 PM today?',
      options: [
        'Would it be possible to reschedule our 3 PM call to 4 PM today?',
        'Change meeting to 4 PM.',
        '3 PM not possible do 4 PM.',
      ],
      tip: '"Would it be possible to..." sounds respectful and collaborative.',
    ),
    AdultCareerChallenge(
      title: 'Thank You After Interview',
      contextMl: 'ഇന്റർവ്യൂ കഴിഞ്ഞ ഉടനെ HR-ന് നന്ദി പറഞ്ഞ് അയക്കുന്ന മെയിൽ:',
      prompt: 'Post-interview thank-you line',
      correctAnswer:
          'Thank you for your time today. I am very excited about this opportunity.',
      options: [
        'Thank you for your time today. I am very excited about this opportunity.',
        'When will I get salary offer?',
        'Interview over thanks.',
      ],
      tip: 'A quick thank-you note after an interview makes you memorable.',
    ),
    AdultCareerChallenge(
      title: 'Task Completion Update',
      contextMl: 'ഒരു ജോലി പൂർത്തിയായപ്പോൾ ടീം ലീഡിനെ അറിയിക്കുന്നത്:',
      prompt: 'Confirming you finished the monthly report',
      correctAnswer:
          'I have completed the monthly report and shared the link with you.',
      options: [
        'I have completed the monthly report and shared the link with you.',
        'Report finish done.',
        'I did it check.',
      ],
      tip: 'State what is done AND where to find it in one clear sentence.',
    ),
    AdultCareerChallenge(
      title: 'Asking for Clarification',
      contextMl: 'തന്ന ടാസ്ക് വ്യക്തമായില്ലെങ്കിൽ സംശയം ചോദിക്കുന്നത്:',
      prompt: 'Asking your manager to clarify a deadline',
      correctAnswer:
          'Could you please confirm the final deadline for this task?',
      options: [
        'Could you please confirm the final deadline for this task?',
        'Tell me when to finish fast.',
        'I have a doubt on date.',
      ],
      tip: 'Always confirm deadlines politely in writing.',
    ),
    AdultCareerChallenge(
      title: 'Sharing Payment Receipt',
      contextMl: 'പേയ്മെന്റ് സ്ക്രീൻഷോട്ട് / ബിൽ അയക്കുമ്പോൾ:',
      prompt: 'Sending an invoice payment confirmation',
      correctAnswer:
          'Please find the payment confirmation attached. Let me know once received.',
      options: [
        'Please find the payment confirmation attached. Let me know once received.',
        'Money sent check phone.',
        'Paid ok.',
      ],
      tip: 'Ask for a quick confirmation ("Let me know once received").',
    ),
    AdultCareerChallenge(
      title: 'Polite Decline',
      contextMl: 'ഒരു ഓഫർ അല്ലെങ്കിൽ ടാസ്ക് ഇപ്പോൾ ചെയ്യാൻ കഴിയില്ലെന്ന് മാന്യമായി പറയുന്നത്:',
      prompt: 'Politely declining an extra weekend shift',
      correctAnswer:
          'Thank you for asking, but I have a prior commitment this weekend.',
      options: [
        'Thank you for asking, but I have a prior commitment this weekend.',
        'No I cannot come.',
        'Weekend holiday no work.',
      ],
      tip: '"Prior commitment" is polite without over-explaining.',
    ),
  ];

  static const List<AdultCareerChallenge> _emailPoolB = [
    AdultCareerChallenge(
      title: 'Professional Greeting',
      contextMl: 'പേരറിയാത്ത ഒരു HR-ന് മെയിൽ തുടങ്ങുമ്പോൾ:',
      prompt: 'Best formal opening when you do not know the name',
      correctAnswer: 'Dear Hiring Manager,',
      options: ['Dear Hiring Manager,', 'Hey bro,', 'Dear Sir/Madam ji,'],
      tip: '"Dear Hiring Manager," is modern and globally accepted.',
    ),
    AdultCareerChallenge(
      title: 'Email Closing',
      contextMl: 'ഒരു പ്രൊഫഷണൽ ഇമെയിൽ അവസാനിപ്പിക്കുമ്പോൾ:',
      prompt: 'Best sign-off before your name',
      correctAnswer: 'Best regards,',
      options: ['Best regards,', 'Bye bye,', 'Yours faithfully forever,'],
      tip: '"Best regards," works for almost every business email.',
    ),
    AdultCareerChallenge(
      title: 'Work From Home Request',
      contextMl: 'വീട്ടിലിരുന്ന് ജോലി ചെയ്യാൻ (WFH) അനുവാദം ചോദിക്കുമ്പോൾ:',
      prompt: 'Requesting WFH for tomorrow',
      correctAnswer:
          'Could I work from home tomorrow? I will stay available on Slack and phone.',
      options: [
        'Could I work from home tomorrow? I will stay available on Slack and phone.',
        'Tomorrow WFH ok?',
        'I am working from house tomorrow.',
      ],
      tip: 'Reassure your manager that you will remain reachable.',
    ),
    AdultCareerChallenge(
      title: 'Document Request',
      contextMl: 'മുൻ കമ്പനിയിൽ നിന്ന് Experience Letter ചോദിക്കുമ്പോൾ:',
      prompt: 'Requesting your relieving letter from HR',
      correctAnswer:
          'Could you please share my experience letter at your earliest convenience?',
      options: [
        'Could you please share my experience letter at your earliest convenience?',
        'Send my certificate urgent!',
        'Give me experience paper.',
      ],
      tip: '"At your earliest convenience" is polite and professional.',
    ),
    AdultCareerChallenge(
      title: 'Apology for Mistake',
      contextMl: 'തെറ്റായ ഫയൽ അയച്ചുപോയെങ്കിൽ ക്ഷമ ചോദിക്കുന്നത്:',
      prompt: 'Correcting a wrong attachment',
      correctAnswer:
          'Apologies for the confusion. Please find the updated file attached.',
      options: [
        'Apologies for the confusion. Please find the updated file attached.',
        'Sorry wrong file sent by mistake.',
        'Ignore old one take this.',
      ],
      tip: 'Apologize briefly and immediately provide the corrected file.',
    ),
    AdultCareerChallenge(
      title: 'Joining Confirmation',
      contextMl: 'ജോബ് ഓഫർ സ്വീകരിച്ച് Joining Date ഉറപ്പിക്കുമ്പോൾ:',
      prompt: 'Accepting a job offer via email',
      correctAnswer:
          'I am delighted to accept the offer and confirm my joining date as Monday.',
      options: [
        'I am delighted to accept the offer and confirm my joining date as Monday.',
        'Ok I will join Monday.',
        'Offer accepted thanks.',
      ],
      tip: 'Show enthusiasm ("delighted to accept") and confirm the exact date.',
    ),
    AdultCareerChallenge(
      title: 'WhatsApp Voice Note Intro',
      contextMl: 'ക്ലയന്റിന് വലിയ കാര്യം പറയുന്നതിന് മുൻപ് WhatsApp-ൽ:',
      prompt: 'Asking before calling a client',
      correctAnswer:
          'Hi [Name], is this a good time for a quick 5-minute call?',
      options: [
        'Hi [Name], is this a good time for a quick 5-minute call?',
        'Call me now.',
        'Are you free pick up phone.',
      ],
      tip: 'Always text before calling a client or senior.',
    ),
    AdultCareerChallenge(
      title: 'Out of Office Auto-Reply',
      contextMl: 'ലീവിലായിരിക്കുമ്പോൾ മെയിലിൽ വെക്കേണ്ട Auto-Reply:',
      prompt: 'Clear out-of-office message',
      correctAnswer:
          'I am currently on leave and will return on Monday. For urgent matters, please contact...',
      options: [
        'I am currently on leave and will return on Monday. For urgent matters, please contact...',
        'I am on holiday do not mail.',
        'Not in office today.',
      ],
      tip: 'Always mention your return date and an alternate contact.',
    ),
    AdultCareerChallenge(
      title: 'Salary Negotiation Intro',
      contextMl: 'ശമ്പളത്തെക്കുറിച്ച് മാന്യമായി ചോദിക്കുമ്പോൾ:',
      prompt: 'Discussing compensation politely',
      correctAnswer:
          'Based on my experience, could we discuss a package around this range?',
      options: [
        'Based on my experience, could we discuss a package around this range?',
        'This salary is very low give more.',
        'How much money you give?',
      ],
      tip: 'Tie your salary expectation to your skills and experience.',
    ),
    AdultCareerChallenge(
      title: 'Project Handover Note',
      contextMl: 'ജോലി മറ്റൊരാൾക്ക് കൈമാറുമ്പോൾ:',
      prompt: 'Handing over a client account',
      correctAnswer:
          'I have updated the handover sheet with all client notes and pending tasks.',
      options: [
        'I have updated the handover sheet with all client notes and pending tasks.',
        'Everything is in the sheet see it.',
        'Now you handle this client.',
      ],
      tip: 'Clear handovers show strong ownership.',
    ),
    AdultCareerChallenge(
      title: 'Asking for Feedback',
      contextMl: 'പ്രസന്റേഷൻ കഴിഞ്ഞു അഭിപ്രായം ചോദിക്കുമ്പോൾ:',
      prompt: 'Requesting feedback from your lead',
      correctAnswer:
          'I would appreciate any feedback you have on my presentation today.',
      options: [
        'I would appreciate any feedback you have on my presentation today.',
        'Was my presentation good or bad?',
        'Tell me my marks.',
      ],
      tip: '"I would appreciate any feedback" shows a growth mindset.',
    ),
    AdultCareerChallenge(
      title: 'Weekly Status Summary',
      contextMl: 'ആഴ്ചയിലെ ജോലികൾ ചുരുക്കി അയക്കുമ്പോൾ:',
      prompt: 'Opening a weekly update email',
      correctAnswer:
          'Here is a quick summary of this week’s progress and next week’s priorities.',
      options: [
        'Here is a quick summary of this week’s progress and next week’s priorities.',
        'This week I worked a lot.',
        'Check all things I did.',
      ],
      tip: 'Managers love bulleted summaries of progress + next steps.',
    ),
    AdultCareerChallenge(
      title: 'Referencing a Referral',
      contextMl: 'ആരെങ്കിലും റെഫർ ചെയ്ത ജോലിക്ക് മെയിൽ അയക്കുമ്പോൾ:',
      prompt: 'Mentioning a referral in the first line',
      correctAnswer:
          'I am reaching out regarding the Analyst role, as suggested by [Friend Name].',
      options: [
        'I am reaching out regarding the Analyst role, as suggested by [Friend Name].',
        '[Friend Name] told me to message you for job.',
        'Give me job my friend is there.',
      ],
      tip: 'Put the referral name in the very first sentence!',
    ),
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // STEP 8: Listening Comprehension (11 x 13 = 143 unique pairs)
  // ─────────────────────────────────────────────────────────────────────────
  static const List<AdultCareerChallenge> _listeningPoolA = [
    AdultCareerChallenge(
      title: 'Friend Asks How You Are',
      contextMl:
          'ഒരാൾ പെട്ടെന്ന് "Hey, how are you doing today?" എന്ന് ചോദിച്ചാൽ എങ്ങനെ സ്വാഭാവികമായി മറുപടി പറയും?',
      prompt: 'Hey! Long time no see — how are you doing today?',
      correctAnswer: 'I am doing great, thanks! How about you?',
      options: [
        'I am doing great, thanks! How about you?',
        'Yes, tomorrow morning at 9 AM.',
        'I am going to the market yesterday.',
      ],
      tip: 'In real life, answer warmly and ask "How about you?" back.',
    ),
    AdultCareerChallenge(
      title: 'HR Interview Call',
      contextMl: 'HR പറയുന്നത് ശ്രദ്ധിച്ച് കേൾക്കുക:',
      prompt:
          'We liked your resume. Please bring two copies of your CV and a photo ID for tomorrow’s interview.',
      correctAnswer: 'Two copies of CV and a photo ID',
      options: [
        'Two copies of CV and a photo ID',
        'Original degree certificate only',
        'Laptop and charger',
      ],
      tip: 'Catch action items: "Please bring...".',
    ),
    AdultCareerChallenge(
      title: 'Airport Gate Announcement',
      contextMl: 'യാത്രാ അറിയിപ്പ് ശ്രദ്ധിച്ച് കേൾക്കുക:',
      prompt:
          'Passengers for Flight 402 to Dubai, boarding now begins at Gate 14 instead of Gate 9.',
      correctAnswer: 'Go to Gate 14',
      options: ['Go to Gate 14', 'Go to Gate 9', 'Flight is delayed'],
      tip: '"Instead of" tells you the old gate is no longer valid.',
    ),
    AdultCareerChallenge(
      title: 'Client Deadline Request',
      contextMl: 'ക്ലയന്റ് പറയുന്നത് ശ്രദ്ധിക്കുക:',
      prompt:
          'The design looks great! Just change the header color to navy blue and send it before 5 PM.',
      correctAnswer: 'Change header to navy blue before 5 PM',
      options: [
        'Change header to navy blue before 5 PM',
        'Redesign the whole page',
        'Send it next Monday',
      ],
      tip: 'Focus on the exact change requested + deadline.',
    ),
    AdultCareerChallenge(
      title: 'IT Helpdesk Instruction',
      contextMl: 'IT സപ്പോർട്ട് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Please restart your laptop first, and if the VPN still fails, reset your password.',
      correctAnswer: 'Restart laptop first, then reset password if needed',
      options: [
        'Restart laptop first, then reset password if needed',
        'Buy a new router immediately',
        'Delete the VPN app',
      ],
      tip: 'Notice the step-by-step order ("first..., if...").',
    ),
    AdultCareerChallenge(
      title: 'Hotel Reception Check-In',
      contextMl: 'റിസപ്ഷനിസ്റ്റ് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Your room is on the fourth floor. Breakfast is served from 7 to 10 AM in the lobby café.',
      correctAnswer: 'Room on 4th floor, breakfast 7–10 AM',
      options: [
        'Room on 4th floor, breakfast 7–10 AM',
        'Room on 7th floor, no breakfast',
        'Breakfast is at 11 AM',
      ],
      tip: 'Separate numbers carefully: floor number vs meal hours.',
    ),
    AdultCareerChallenge(
      title: 'Manager Task Priority',
      contextMl: 'മാനേജർ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Leave the monthly sheet for tomorrow. Today, focus only on sending the client invoice.',
      correctAnswer: 'Send the client invoice today',
      options: [
        'Send the client invoice today',
        'Finish the monthly sheet today',
        'Take the day off',
      ],
      tip: '"Focus only on..." signals the top priority.',
    ),
    AdultCareerChallenge(
      title: 'Delivery Update',
      contextMl: 'ഡെലിവറി ഏജന്റ് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'I am outside your office main gate with your parcel. Could you send someone down?',
      correctAnswer: 'Parcel is at the main gate now',
      options: [
        'Parcel is at the main gate now',
        'Parcel will arrive next week',
        'Wrong address given',
      ],
      tip: '"Outside your main gate" means immediate pickup.',
    ),
    AdultCareerChallenge(
      title: 'Bank Verification Call',
      contextMl: 'ബാങ്ക് ഉദ്യോഗസ്ഥൻ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'To activate your card, please visit the nearest branch or use the official mobile app.',
      correctAnswer: 'Activate via branch or official app',
      options: [
        'Activate via branch or official app',
        'Share your OTP over the phone',
        'Wait 30 days',
      ],
      tip: 'Listen for safe options ("or") and never share OTPs.',
    ),
    AdultCareerChallenge(
      title: 'Team Lunch Plan',
      contextMl: 'സഹപ്രവർത്തകൻ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'We are ordering lunch at 1:15 PM. Let me know if you prefer veg or non-veg.',
      correctAnswer: 'Reply with veg or non-veg preference',
      options: [
        'Reply with veg or non-veg preference',
        'Lunch is at 3 PM',
        'Bring your own food',
      ],
      tip: 'Catch the question/request at the end.',
    ),
    AdultCareerChallenge(
      title: 'Salary Credit Notice',
      contextMl: 'ഫിനാൻസ് ടീം പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Due to a bank holiday on Friday, salaries will be credited on Thursday evening.',
      correctAnswer: 'Salaries arrive earlier on Thursday',
      options: [
        'Salaries arrive earlier on Thursday',
        'Salaries are delayed to Monday',
        'No salary this month',
      ],
      tip: '"Due to..." explains the reason for the schedule shift.',
    ),
  ];

  static const List<AdultCareerChallenge> _listeningPoolB = [
    AdultCareerChallenge(
      title: 'Asking Someone to Repeat',
      contextMl:
          'ഒരാൾ വേഗത്തിൽ സംസാരിച്ചത് വ്യക്തമായില്ലെങ്കിൽ മാന്യമായി എങ്ങനെ മറുപടി പറയും?',
      prompt: 'We can meet near the metro station at 5:30 PM sharp.',
      correctAnswer: 'Sorry, could you say that again please?',
      options: [
        'Sorry, could you say that again please?',
        'No, I do not like the metro.',
        'You are speaking too fast, stop.',
      ],
      tip: 'Politely say "Sorry, could you say that again please?" anytime.',
    ),
    AdultCareerChallenge(
      title: 'Client Budget Feedback',
      contextMl: 'ക്ലയന്റ് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Your proposal is strong, though the budget is slightly above our limit. Can we trim 10%?',
      correctAnswer: 'Reduce the budget by 10%',
      options: [
        'Reduce the budget by 10%',
        'Increase the price by 10%',
        'Proposal was rejected completely',
      ],
      tip: '"Trim 10%" means reduce by 10%.',
    ),
    AdultCareerChallenge(
      title: 'Training Session Location',
      contextMl: 'ട്രെയിനർ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Today’s Excel workshop is online only; do not come to the training hall.',
      correctAnswer: 'Join online, not in person',
      options: [
        'Join online, not in person',
        'Go to the training hall',
        'Workshop is cancelled',
      ],
      tip: '"Online only" + "do not come" makes the location clear.',
    ),
    AdultCareerChallenge(
      title: 'Job Offer Timeline',
      contextMl: 'റിക്രൂട്ടർ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'You cleared the technical round! Expect the final offer letter by Wednesday.',
      correctAnswer: 'Offer letter arrives by Wednesday',
      options: [
        'Offer letter arrives by Wednesday',
        'One more technical round left',
        'Rejected after interview',
      ],
      tip: '"Cleared" means you passed the round!',
    ),
    AdultCareerChallenge(
      title: 'Doctor Appointment Slot',
      contextMl: 'ക്ലിനിക്കിൽ നിന്ന് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Dr. Nair is available at 4:15 PM today, or 10:00 AM tomorrow. Which works for you?',
      correctAnswer: 'Choose between 4:15 PM today or 10 AM tomorrow',
      options: [
        'Choose between 4:15 PM today or 10 AM tomorrow',
        'Doctor is away all week',
        'Come without appointment',
      ],
      tip: '"Which works for you?" invites you to pick one option.',
    ),
    AdultCareerChallenge(
      title: 'Cab Driver Call',
      contextMl: 'ഡ്രൈവർ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'I have reached the Metro pillar 42. I am driving a white Swift.',
      correctAnswer: 'Look for a white Swift at Pillar 42',
      options: [
        'Look for a white Swift at Pillar 42',
        'Driver is 20 minutes away',
        'Go to Pillar 24',
      ],
      tip: 'Always note the landmark and vehicle color.',
    ),
    AdultCareerChallenge(
      title: 'Project Risk Alert',
      contextMl: 'ടീം ലീഡ് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'If the vendor delays delivery, we must inform the client before noon.',
      correctAnswer: 'Inform client before 12 PM if delayed',
      options: [
        'Inform client before 12 PM if delayed',
        'Wait until evening',
        'Cancel the vendor today',
      ],
      tip: '"Before noon" = before 12:00 PM.',
    ),
    AdultCareerChallenge(
      title: 'Gym / Membership Renewal',
      contextMl: 'സപ്പോർട്ട് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Your annual plan expires on the 30th. Renew this week to get a 20% discount.',
      correctAnswer: 'Renew this week for 20% off',
      options: [
        'Renew this week for 20% off',
        'Plan already expired last month',
        'Price increased by 20%',
      ],
      tip: 'Listen for expiry date + discount condition.',
    ),
    AdultCareerChallenge(
      title: 'Office Security Rule',
      contextMl: 'സെക്യൂരിറ്റി പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Visitors must sign in at the front desk and wear a temporary badge.',
      correctAnswer: 'Sign in at front desk & wear badge',
      options: [
        'Sign in at front desk & wear badge',
        'Walk straight to the 5th floor',
        'No visitors allowed ever',
      ],
      tip: '"Must" indicates a mandatory rule.',
    ),
    AdultCareerChallenge(
      title: 'Feedback Call Summary',
      contextMl: 'സൂപ്പർവൈസർ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Your communication improved a lot this month. Just work on keeping emails shorter.',
      correctAnswer: 'Good progress; make emails more concise',
      options: [
        'Good progress; make emails more concise',
        'Communication is poor',
        'Write longer emails',
      ],
      tip: 'Spot both the praise and the one improvement point.',
    ),
    AdultCareerChallenge(
      title: 'Train Platform Change',
      contextMl: 'സ്റ്റേഷൻ അറിയിപ്പ് കേൾക്കുക:',
      prompt:
          'The 6:45 Express will now depart from Platform 3, not Platform 1.',
      correctAnswer: 'Board at Platform 3',
      options: [
        'Board at Platform 3',
        'Board at Platform 1',
        'Train is at 7:45',
      ],
      tip: 'Catch the corrected platform number.',
    ),
    AdultCareerChallenge(
      title: 'Customer Support Refund',
      contextMl: 'കസ്റ്റമർ കെയർ പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Your refund has been approved and will reflect in your account within 3 business days.',
      correctAnswer: 'Refund arrives in 3 working days',
      options: [
        'Refund arrives in 3 working days',
        'Refund was denied',
        'Cash will be mailed',
      ],
      tip: '"Business days" means Monday–Friday (working days).',
    ),
    AdultCareerChallenge(
      title: 'Conference Registration',
      contextMl: 'ഇവന്റ് ഡെസ്ക് പറയുന്നത് കേൾക്കുക:',
      prompt:
          'Show your QR code ticket at Counter 2 to collect your welcome kit.',
      correctAnswer: 'Show QR code at Counter 2',
      options: [
        'Show QR code at Counter 2',
        'Buy a new ticket at Counter 5',
        'Welcome kit is sold out',
      ],
      tip: 'Catch the exact counter and required item.',
    ),
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // STEP 9: Interview & HR Q&A Builder (11 x 13 = 143 unique pairs)
  // ─────────────────────────────────────────────────────────────────────────
  static const List<AdultCareerChallenge> _interviewPoolA = [
    AdultCareerChallenge(
      title: 'Tell Me About Yourself',
      contextMl: 'ഇന്റർവ്യൂവിലെ ആദ്യ ചോദ്യം: നിങ്ങളെക്കുറിച്ച് ചുരുക്കി എങ്ങനെ പറയാം?',
      prompt: 'HR: "Tell me a little about yourself."',
      correctAnswer: 'I am a hard-working graduate ready to learn.',
      options: [
        'I am a hard-working graduate ready to learn.',
        'My name is Arun, my father is a businessman, I like cricket.',
        'Everything is already written in my resume sir.',
      ],
      tip: 'Keep it minimal, clear, and confident.',
    ),
    AdultCareerChallenge(
      title: 'Why Should We Hire You?',
      contextMl: 'നിങ്ങളെ എന്തിനാണ് തിരഞ്ഞെടുക്കേണ്ടത് എന്ന് ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "Why should we hire you?"',
      correctAnswer:
          'I learn new tools fast, work well under deadlines, and bring hands-on skills that match your team’s needs.',
      options: [
        'I learn new tools fast, work well under deadlines, and bring hands-on skills that match your team’s needs.',
        'Because I really need a salary right now.',
        'I am very hard working and honest please give me a chance.',
      ],
      tip: 'Connect your strengths directly to the company’s needs.',
    ),
    AdultCareerChallenge(
      title: 'Your Greatest Strength',
      contextMl: 'നിങ്ങളുടെ ഏറ്റവും വലിയ കഴിവ് എന്താണെന്ന് ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "What is your greatest strength?"',
      correctAnswer:
          'Clear communication and staying calm when handling tight deadlines.',
      options: [
        'Clear communication and staying calm when handling tight deadlines.',
        'I never make any mistakes in my life.',
        'I can work 24 hours without sleeping.',
      ],
      tip: 'Pick 1–2 realistic strengths and back them up with an example.',
    ),
    AdultCareerChallenge(
      title: 'Handling Weakness Question',
      contextMl: 'നിങ്ങളുടെ പോരായ്മ (Weakness) എന്താണെന്ന് ചോദിക്കുമ്പോൾ ബുദ്ധിപരമായ ഉത്തരം:',
      prompt: 'HR: "What is your biggest weakness?"',
      correctAnswer:
          'I used to spend too much time perfecting details, so now I use checklists to stay on schedule.',
      options: [
        'I used to spend too much time perfecting details, so now I use checklists to stay on schedule.',
        'I get angry very fast with teammates.',
        'I have zero weaknesses.',
      ],
      tip: 'Mention a small flaw AND how you are actively improving it.',
    ),
    AdultCareerChallenge(
      title: 'Why Leave Current Job?',
      contextMl: 'പഴയ ജോലി വിടാനുള്ള കാരണം ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "Why are you leaving your current job?"',
      correctAnswer:
          'I am looking for bigger growth opportunities and new responsibilities.',
      options: [
        'I am looking for bigger growth opportunities and new responsibilities.',
        'My current boss is very bad and toxic.',
        'The work was too boring and I got lazy.',
      ],
      tip: 'Never badmouth your previous manager or company.',
    ),
    AdultCareerChallenge(
      title: 'Salary Expectation',
      contextMl: 'എത്ര ശമ്പളം പ്രതീക്ഷിക്കുന്നു എന്ന് ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "What are your salary expectations?"',
      correctAnswer:
          'I am open to a fair package matching industry standards and my skills.',
      options: [
        'I am open to a fair package matching industry standards and my skills.',
        'Give me whatever you want.',
        'I want double my old salary.',
      ],
      tip: 'Show flexibility while anchoring to industry standards.',
    ),
    AdultCareerChallenge(
      title: 'Handling Pressure',
      contextMl: 'ജോലി സമ്മർദ്ദം (Work Pressure) എങ്ങനെ കൈകാര്യം ചെയ്യും?',
      prompt: 'HR: "How do you handle work pressure?"',
      correctAnswer:
          'I break big tasks into small priorities and focus on one step at a time.',
      options: [
        'I break big tasks into small priorities and focus on one step at a time.',
        'I panic and ask others to do my job.',
        'I just ignore deadlines.',
      ],
      tip: 'Show a calm, structured method for handling pressure.',
    ),
    AdultCareerChallenge(
      title: '5-Year Goal',
      contextMl: '5 വർഷത്തിന് ശേഷം നിങ്ങൾ എവിടെ എത്താൻ ആഗ്രഹിക്കുന്നു?',
      prompt: 'HR: "Where do you see yourself in 5 years?"',
      correctAnswer:
          'I want to master this role, take on leadership, and grow with the company.',
      options: [
        'I want to master this role, take on leadership, and grow with the company.',
        'I want to start my own shop and leave.',
        'I have no idea about tomorrow.',
      ],
      tip: 'Show ambition that aligns with growing inside the company.',
    ),
    AdultCareerChallenge(
      title: 'Teamwork vs Solo',
      contextMl: 'ടീം ആയി ജോലി ചെയ്യാനാണോ ഒറ്റയ്ക്ക് ചെയ്യാനാണോ ഇഷ്ടം?',
      prompt: 'HR: "Do you prefer working in a team or alone?"',
      correctAnswer:
          'I enjoy collaborating in a team, and I can also take ownership independently.',
      options: [
        'I enjoy collaborating in a team, and I can also take ownership independently.',
        'I hate working with other people.',
        'I only talk when forced.',
      ],
      tip: 'Balanced answer: good in teams AND reliable alone.',
    ),
    AdultCareerChallenge(
      title: 'Career Gap Explanation',
      contextMl: 'ജോലിയിൽ ഒരു ഗ്യാപ്പ് ഉണ്ടെങ്കിൽ അത് എങ്ങനെ മാന്യമായി പറയാം?',
      prompt: 'HR: "Why is there a 6-month gap on your resume?"',
      correctAnswer:
          'I took time for family responsibilities and upgraded my skills with online courses.',
      options: [
        'I took time for family responsibilities and upgraded my skills with online courses.',
        'I was sitting idle at home doing nothing.',
        'Nobody called me for interview.',
      ],
      tip: 'Be honest and highlight any learning or skill building during the gap.',
    ),
    AdultCareerChallenge(
      title: 'Questions for the Interviewer',
      contextMl: 'ഇന്റർവ്യൂ അവസാനം "ഞങ്ങളോട് എന്തെങ്കിലും ചോദിക്കാനുണ്ടോ?" എന്ന് ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "Do you have any questions for us?"',
      correctAnswer:
          'Yes, what does success look like in the first 90 days of this role?',
      options: [
        'Yes, what does success look like in the first 90 days of this role?',
        'No, nothing to ask.',
        'How many holidays do I get?',
      ],
      tip: 'Asking smart questions shows genuine interest in performing well.',
    ),
  ];

  static const List<AdultCareerChallenge> _interviewPoolB = [
    AdultCareerChallenge(
      title: 'Why This Company?',
      contextMl: 'എന്തുകൊണ്ട് ഈ ജോലിക്ക് അപേക്ഷിച്ചു എന്ന് ചോദിക്കുമ്പോൾ ചെറിയ ഉത്തരം:',
      prompt: 'HR: "Why do you want to work here?"',
      correctAnswer: 'I want to grow and help your team.',
      options: [
        'I want to grow and help your team.',
        'Your office is very close to my bus stop.',
        'I applied everywhere and you called first.',
      ],
      tip: 'Short, positive, and team-focused.',
    ),
    AdultCareerChallenge(
      title: 'Disagreeing With Manager',
      contextMl: 'മാനേജരുടെ അഭിപ്രായത്തോട് വിയോജിപ്പുണ്ടെങ്കിൽ എന്ത് ചെയ്യും?',
      prompt: 'HR: "What if you disagree with your manager?"',
      correctAnswer:
          'I would share my view respectfully with data, and support the final team decision.',
      options: [
        'I would share my view respectfully with data, and support the final team decision.',
        'I will argue loudly until I win.',
        'I will stay silent and complain later.',
      ],
      tip: 'Respectful honesty + commitment to the final decision.',
    ),
    AdultCareerChallenge(
      title: 'Learning a New Skill',
      contextMl: 'നിങ്ങൾക്ക് അറിയാത്ത ഒരു സോഫ്റ്റ്‌വെയർ പഠിക്കേണ്ടി വന്നാൽ:',
      prompt: 'HR: "You don’t know Tool X. How will you manage?"',
      correctAnswer:
          'I pick up new tools quickly through tutorials and hands-on practice.',
      options: [
        'I pick up new tools quickly through tutorials and hands-on practice.',
        'Then I cannot do that task.',
        'Someone else has to do it for me.',
      ],
      tip: 'Employers value fast learners more than knowing every tool upfront.',
    ),
    AdultCareerChallenge(
      title: 'Proud Achievement',
      contextMl: 'നിങ്ങൾ അഭിമാനിക്കുന്ന ഒരു നേട്ടം പറയാൻ ആവശ്യപ്പെടുമ്പോൾ:',
      prompt: 'HR: "Tell me about an achievement you are proud of."',
      correctAnswer:
          'I streamlined our daily tracking sheet and saved the team 4 hours every week.',
      options: [
        'I streamlined our daily tracking sheet and saved the team 4 hours every week.',
        'I passed 10th standard.',
        'I came to office on time once.',
      ],
      tip: 'Use numbers ("saved 4 hours", "improved by 20%") whenever possible.',
    ),
    AdultCareerChallenge(
      title: 'Handling Angry Customer',
      contextMl: 'ദേഷ്യപ്പെട്ട ഒരു കസ്റ്റമറെ എങ്ങനെ ശാന്തനാക്കും?',
      prompt: 'HR: "How do you deal with an angry customer?"',
      correctAnswer:
          'I listen patiently without interrupting, apologize for the trouble, and offer a clear fix.',
      options: [
        'I listen patiently without interrupting, apologize for the trouble, and offer a clear fix.',
        'I shout back if they shout.',
        'I disconnect the call.',
      ],
      tip: 'Listen → Empathize → Solve.',
    ),
    AdultCareerChallenge(
      title: 'Notice Period Answer',
      contextMl: 'എപ്പോൾ ജോയിൻ ചെയ്യാൻ കഴിയും എന്ന് ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "How soon can you join?"',
      correctAnswer:
          'My notice period is 30 days, and I can check if early release is possible.',
      options: [
        'My notice period is 30 days, and I can check if early release is possible.',
        'Maybe next month or whenever.',
        'I willabscond tomorrow and join.',
      ],
      tip: 'Give an exact number of days and show willingness to coordinate.',
    ),
    AdultCareerChallenge(
      title: 'Relocation Question',
      contextMl: 'വേറെ സിറ്റിയിലേക്ക് മാറാൻ തയ്യാറാണോ എന്ന് ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "Are you comfortable relocating?"',
      correctAnswer:
          'Yes, I am open to relocating for the right career opportunity.',
      options: [
        'Yes, I am open to relocating for the right career opportunity.',
        'No never, only my hometown.',
        'Only if you pay my rent.',
      ],
      tip: 'Give a clear, confident yes or polite boundary.',
    ),
    AdultCareerChallenge(
      title: 'Mistake at Work',
      contextMl: 'ജോലിയിൽ ഒരു തെറ്റ് പറ്റിയാൽ എന്ത് ചെയ്യും?',
      prompt: 'HR: "Tell me about a mistake you made at work."',
      correctAnswer:
          'I missed a detail in a report, owned up immediately, fixed it, and added a double-check step.',
      options: [
        'I missed a detail in a report, owned up immediately, fixed it, and added a double-check step.',
        'I blamed my teammate.',
        'I hid it so nobody noticed.',
      ],
      tip: 'Accountability + prevention is what interviewers look for.',
    ),
    AdultCareerChallenge(
      title: 'Work-Life Balance',
      contextMl: 'അധിക സമയം ജോലി ചെയ്യേണ്ടി വന്നാൽ:',
      prompt: 'HR: "Are you okay with occasional extra hours?"',
      correctAnswer:
          'Yes, during critical deadlines I am happy to step up and support the team.',
      options: [
        'Yes, during critical deadlines I am happy to step up and support the team.',
        'At 5:00 PM sharp I close my laptop no matter what.',
        'Only if you pay double.',
      ],
      tip: 'Show team spirit during crunch times.',
    ),
    AdultCareerChallenge(
      title: 'Leadership Example',
      contextMl: 'ലീഡർഷിപ്പ് കാണിച്ച സന്ദർഭം ചോദിക്കുമ്പോൾ:',
      prompt: 'HR: "Have you ever led a team or initiative?"',
      correctAnswer:
          'Yes, I coordinated a 4-person college project and ensured we delivered on time.',
      options: [
        'Yes, I coordinated a 4-person college project and ensured we delivered on time.',
        'No, I only follow orders.',
        'I was class monitor in 5th grade.',
      ],
      tip: 'Even small coordination examples count as leadership!',
    ),
    AdultCareerChallenge(
      title: 'What Motivates You?',
      contextMl: 'നിങ്ങളെ ജോലിയിൽ പ്രചോദിപ്പിക്കുന്നത് എന്താണ്?',
      prompt: 'HR: "What motivates you at work?"',
      correctAnswer:
          'Solving real problems, learning new skills, and seeing my work make an impact.',
      options: [
        'Solving real problems, learning new skills, and seeing my work make an impact.',
        'Only Friday evening.',
        'Free office coffee.',
      ],
      tip: 'Highlight growth, impact, and problem-solving.',
    ),
    AdultCareerChallenge(
      title: 'Fresher No-Experience Answer',
      contextMl: 'പരിചയസമ്പന്നതയില്ലാത്ത ഫ്രഷർ എങ്ങനെ മറുപടി പറയും?',
      prompt: 'HR: "You have no formal work experience. Why pick you?"',
      correctAnswer:
          'I bring fresh energy, strong basics, and practical projects I built during my studies.',
      options: [
        'I bring fresh energy, strong basics, and practical projects I built during my studies.',
        'Please forgive me I am a fresher.',
        'Everyone starts from zero.',
      ],
      tip: 'Frame being a fresher as adaptability + hunger to learn.',
    ),
    AdultCareerChallenge(
      title: 'Closing Pitch',
      contextMl: 'ഇന്റർവ്യൂ അവസാനിപ്പിക്കുമ്പോൾ:',
      prompt: 'HR: "Thank you, we will get back to you."',
      correctAnswer:
          'Thank you so much for your time. I look forward to hearing from you.',
      options: [
        'Thank you so much for your time. I look forward to hearing from you.',
        'When will you call me tell exact time.',
        'Okay bye.',
      ],
      tip: 'Leave the room with a warm smile and confident closing.',
    ),
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // STEP 10: Phrasal Verbs Pool (paired with 90-day Prepositions)
  // ─────────────────────────────────────────────────────────────────────────
  static const List<AdultCareerChallenge> _phrasalPool = [
    AdultCareerChallenge(
      title: 'Phrasal Verb: Follow up',
      contextMl: 'ഒരു കാര്യത്തിന്റെ പുരോഗതി വീണ്ടും അന്വേഷിക്കുക (Follow up):',
      prompt: 'I will ____ with the client tomorrow morning.',
      correctAnswer: 'follow up',
      options: ['follow up', 'follow down', 'follow out'],
      tip: '"Follow up" = check progress or remind politely.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Look into',
      contextMl: 'ഒരു പ്രശ്നം പരിശോധിക്കുക / അന്വേഷിക്കുക (Look into):',
      prompt: 'Our team is ____ the login issue right now.',
      correctAnswer: 'looking into',
      options: ['looking into', 'looking on', 'looking off'],
      tip: '"Look into" = investigate or examine.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Put off',
      contextMl: 'ഒരു മീറ്റിംഗ് അല്ലെങ്കിൽ പ്ലാൻ മാറ്റിവെക്കുക (Put off):',
      prompt: 'We had to ____ the meeting until Friday.',
      correctAnswer: 'put off',
      options: ['put off', 'put in', 'put up'],
      tip: '"Put off" = postpone.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Wrap up',
      contextMl: 'ഒരു മീറ്റിംഗ് അല്ലെങ്കിൽ ജോലി അവസാനിപ്പിക്കുക (Wrap up):',
      prompt: 'Let’s ____ this call in five minutes.',
      correctAnswer: 'wrap up',
      options: ['wrap up', 'wrap down', 'wrap out'],
      tip: '"Wrap up" = finish or conclude.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Catch up',
      contextMl: 'വിട്ടുപോയ കാര്യങ്ങൾ അപ്ഡേറ്റ് ചെയ്യുക / സംസാരിക്കുക (Catch up):',
      prompt: 'Let’s ____ over coffee after the sprint.',
      correctAnswer: 'catch up',
      options: ['catch up', 'catch down', 'catch in'],
      tip: '"Catch up" = reconnect and share updates.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Carry on',
      contextMl: 'തടസ്സമില്ലാതെ തുടരുക (Carry on):',
      prompt: 'Sorry for interrupting, please ____ with your presentation.',
      correctAnswer: 'carry on',
      options: ['carry on', 'carry off', 'carry out'],
      tip: '"Carry on" = continue.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Figure out',
      contextMl: 'ഒരു പ്രശ്നത്തിന് പരിഹാരം കണ്ടെത്തുക (Figure out):',
      prompt: 'Give me an hour to ____ why the sheet isn’t updating.',
      correctAnswer: 'figure out',
      options: ['figure out', 'figure in', 'figure on'],
      tip: '"Figure out" = solve or understand.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Turn down',
      contextMl: 'ഒരു ഓഫർ നിരസിക്കുക (Turn down):',
      prompt: 'She decided to ____ the offer because of the commute.',
      correctAnswer: 'turn down',
      options: ['turn down', 'turn up', 'turn in'],
      tip: '"Turn down" = politely reject.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Call off',
      contextMl: 'ഒരു പരിപാടി ക്യാൻസൽ ചെയ്യുക (Call off):',
      prompt: 'Due to heavy rain, they had to ____ the outdoor event.',
      correctAnswer: 'call off',
      options: ['call off', 'call on', 'call in'],
      tip: '"Call off" = cancel.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Hand over',
      contextMl: 'ചുമതല കൈമാറുക (Hand over):',
      prompt: 'Please ____ the keys before you leave for the day.',
      correctAnswer: 'hand over',
      options: ['hand over', 'hand out', 'hand in'],
      tip: '"Hand over" = pass responsibility or items to someone.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Bring up',
      contextMl: 'മീറ്റിംഗിൽ ഒരു വിഷയം ഉന്നയിക്കുക (Bring up):',
      prompt: 'I will ____ the budget question in tomorrow’s meeting.',
      correctAnswer: 'bring up',
      options: ['bring up', 'bring down', 'bring off'],
      tip: '"Bring up" = raise a topic for discussion.',
    ),
    AdultCareerChallenge(
      title: 'Phrasal Verb: Back up',
      contextMl: 'ഡാറ്റ സേവ് ചെയ്യുക / പിന്തുണയ്ക്കുക (Back up):',
      prompt: 'Always ____ your files before updating the system.',
      correctAnswer: 'back up',
      options: ['back up', 'back out', 'back off'],
      tip: '"Back up" = make a safety copy or support someone.',
    ),
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // STEP 11: Common Mistakes Fixer (Malayalam -> English Trap)
  // ─────────────────────────────────────────────────────────────────────────
  static const List<AdultCareerChallenge> _mistakesPoolA = [
    AdultCareerChallenge(
      title: 'Myself Trap',
      contextMl: 'സ്വയം പരിചയപ്പെടുത്തുമ്പോൾ "Myself Rahul" എന്ന് പറയുന്നത് തെറ്റാണ്:',
      prompt: 'Fix: "Myself Arun, from Kochi."',
      correctAnswer: 'My name is Arun, and I am from Kochi.',
      options: [
        'My name is Arun, and I am from Kochi.',
        'Myself is Arun from Kochi.',
        'I myself Arun Kochi.',
      ],
      tip: 'Never start a self-introduction with "Myself...".',
    ),
    AdultCareerChallenge(
      title: 'Revert Back Trap',
      contextMl: '"Revert" എന്നാൽ തന്നെ "തിരിച്ചു മറുപടി" എന്നാണ്. "Revert back" തെറ്റാണ്:',
      prompt: 'Fix: "Please revert back to my email."',
      correctAnswer: 'Please reply to my email.',
      options: [
        'Please reply to my email.',
        'Please revert back again.',
        'Please return back to my email.',
      ],
      tip: 'Use "reply" or "get back to me" instead of "revert back".',
    ),
    AdultCareerChallenge(
      title: 'I Have a Doubt Trap',
      contextMl: 'ഓഫീസിൽ സംശയം ചോദിക്കുമ്പോൾ "I have a doubt" എന്നതിനേക്കാൾ നല്ലത്:',
      prompt: 'Fix: "Sir, I have a small doubt."',
      correctAnswer: 'I have a quick question.',
      options: [
        'I have a quick question.',
        'I am having one doubt.',
        'Doubt is there sir.',
      ],
      tip: '"Doubt" sounds like distrust globally; say "I have a question".',
    ),
    AdultCareerChallenge(
      title: 'Pass Out Trap',
      contextMl: '"Passed out" എന്നാൽ ബോധം കെട്ടു വീഴുക എന്നാണ്! പഠിച്ചിറങ്ങുന്നതിന്:',
      prompt: 'Fix: "I passed out from college in 2023."',
      correctAnswer: 'I graduated from college in 2023.',
      options: [
        'I graduated from college in 2023.',
        'I passed out from college in 2023.',
        'I fainted from college in 2023.',
      ],
      tip: 'Always say "graduated" for finishing college!',
    ),
    AdultCareerChallenge(
      title: 'I Am Agree Trap',
      contextMl: '"Agree" ഒരു verb ആണ്, അതിനൊപ്പം "am" വേണ്ട:',
      prompt: 'Fix: "Yes, I am agree with you."',
      correctAnswer: 'Yes, I agree with you.',
      options: [
        'Yes, I agree with you.',
        'Yes, I am agreeing always.',
        'Yes, I am agree.',
      ],
      tip: 'Say "I agree", never "I am agree".',
    ),
    AdultCareerChallenge(
      title: 'Prepone Trap',
      contextMl: 'മീറ്റിംഗ് നേരത്തെയാക്കുന്നതിന് "Prepone" എന്നതിന് പകരം:',
      prompt: 'Fix: "Can we prepone the call?"',
      correctAnswer: 'Can we move the call earlier?',
      options: [
        'Can we move the call earlier?',
        'Can we prepone back the call?',
        'Can we before-pone the call?',
      ],
      tip: '"Move earlier" or "bring forward" is understood everywhere.',
    ),
    AdultCareerChallenge(
      title: 'Cousin Brother Trap',
      contextMl: 'Cousin എന്ന് പറഞ്ഞാൽ മതി; Brother/Sister ചേർക്കേണ്ടതില്ല:',
      prompt: 'Fix: "He is my cousin brother."',
      correctAnswer: 'He is my cousin.',
      options: [
        'He is my cousin.',
        'He is my cousin brother.',
        'He is my uncle’s brother.',
      ],
      tip: '"Cousin" already works for both male and female relatives.',
    ),
    AdultCareerChallenge(
      title: 'Today Morning Trap',
      contextMl: '"Today morning" തെറ്റാണ്; ശരിയായ പ്രയോഗം:',
      prompt: 'Fix: "I reached office today morning."',
      correctAnswer: 'I reached the office this morning.',
      options: [
        'I reached the office this morning.',
        'I reached office today morning.',
        'I reached office on today morning.',
      ],
      tip: 'Say "this morning", "this afternoon", "this evening".',
    ),
    AdultCareerChallenge(
      title: 'Years Back Trap',
      contextMl: 'കഴിഞ്ഞു പോയ സമയത്തിന് "ago" ഉപയോഗിക്കുക:',
      prompt: 'Fix: "I joined two years back."',
      correctAnswer: 'I joined two years ago.',
      options: [
        'I joined two years ago.',
        'I joined before two years.',
        'I joined two years behind.',
      ],
      tip: '"Two years ago" is crisp and natural.',
    ),
    AdultCareerChallenge(
      title: 'Good Name Trap',
      contextMl: '"What is your good name?" എന്നതിന് പകരം:',
      prompt: 'Fix: "May I know your good name?"',
      correctAnswer: 'May I have your name, please?',
      options: [
        'May I have your name, please?',
        'What is your good name?',
        'Tell your nice name.',
      ],
      tip: '"May I have your name, please?" sounds natural and polite.',
    ),
    AdultCareerChallenge(
      title: 'Do One Thing Trap',
      contextMl: '"Do one thing" എന്നതിന് പകരം പ്രൊഫഷണൽ ആയി:',
      prompt: 'Fix: "Do one thing, send me the PDF."',
      correctAnswer: 'Could you please send me the PDF?',
      options: [
        'Could you please send me the PDF?',
        'Do one thing fast, send PDF.',
        'You do one thing now.',
      ],
      tip: 'Skip "do one thing" and ask directly and politely.',
    ),
  ];

  static const List<AdultCareerChallenge> _mistakesPoolB = [
    AdultCareerChallenge(
      title: 'Discuss About Trap',
      contextMl: '"Discuss"-ന് ശേഷം "about" ഉപയോഗിക്കരുത്:',
      prompt: 'Fix: "Let’s discuss about the project."',
      correctAnswer: 'Let’s discuss the project.',
      options: [
        'Let’s discuss the project.',
        'Let’s discuss about the project.',
        'Let’s discussing the project.',
      ],
      tip: 'Discuss + object directly (no "about").',
    ),
    AdultCareerChallenge(
      title: 'Return Back Trap',
      contextMl: '"Return" എന്നാൽ തന്നെ തിരിച്ചുവരിക എന്നാണ്:',
      prompt: 'Fix: "He returned back from Dubai."',
      correctAnswer: 'He returned from Dubai.',
      options: [
        'He returned from Dubai.',
        'He returned back from Dubai.',
        'He came return back.',
      ],
      tip: 'Never combine "return" with "back".',
    ),
    AdultCareerChallenge(
      title: 'Explain Me Trap',
      contextMl: '"Explain" എന്നതിനൊപ്പം "to me" ചേർക്കണം:',
      prompt: 'Fix: "Please explain me this rule."',
      correctAnswer: 'Please explain this rule to me.',
      options: [
        'Please explain this rule to me.',
        'Please explain me this rule.',
        'Explain for me.',
      ],
      tip: 'Always say "explain [something] to [someone]".',
    ),
    AdultCareerChallenge(
      title: 'Did Not Knew Trap',
      contextMl: '"Did"-ന് ശേഷം എപ്പോഴും Verb-ന്റെ Base form (know) ആണ് വരേണ്ടത്:',
      prompt: 'Fix: "I didn’t knew about the meeting."',
      correctAnswer: 'I didn’t know about the meeting.',
      options: [
        'I didn’t know about the meeting.',
        'I didn’t knew about the meeting.',
        'I didn’t knowing about the meeting.',
      ],
      tip: 'did + base verb: didn’t know, didn’t go, didn’t see.',
    ),
    AdultCareerChallenge(
      title: 'More Better Trap',
      contextMl: '"Better" തന്നെ comparative ആണ്; അതിനൊപ്പം "more" വേണ്ട:',
      prompt: 'Fix: "This design is more better."',
      correctAnswer: 'This design is much better.',
      options: [
        'This design is much better.',
        'This design is more better.',
        'This design is most better.',
      ],
      tip: 'Use "much better", never "more better".',
    ),
    AdultCareerChallenge(
      title: 'Information(s) Trap',
      contextMl: '"Information", "Equipment", "Feedback" എന്നിവയ്ക്ക് plural (-s) ഇല്ല:',
      prompt: 'Fix: "Thank you for the informations."',
      correctAnswer: 'Thank you for the information.',
      options: [
        'Thank you for the information.',
        'Thank you for the informations.',
        'Thank you for many informations.',
      ],
      tip: 'Information is uncountable — never add "s".',
    ),
    AdultCareerChallenge(
      title: 'Listening Music Trap',
      contextMl: '"Listen"-ന് ശേഷം എപ്പോഴും "to" വേണം:',
      prompt: 'Fix: "I am listening your voice."',
      correctAnswer: 'I am listening to your voice.',
      options: [
        'I am listening to your voice.',
        'I am listening your voice.',
        'I am listen to you.',
      ],
      tip: 'Always "listen to".',
    ),
    AdultCareerChallenge(
      title: 'Coping Up Trap',
      contextMl: '"Cope up with" തെറ്റാണ്; ശരി "Cope with":',
      prompt: 'Fix: "I can cope up with the workload."',
      correctAnswer: 'I can cope with the workload.',
      options: [
        'I can cope with the workload.',
        'I can cope up with the workload.',
        'I can coping up the workload.',
      ],
      tip: 'Just say "cope with", no "up".',
    ),
    AdultCareerChallenge(
      title: 'Marriage Anniversary Trap',
      contextMl: 'വിവാഹ വാർഷികത്തിന് ശരിയായ പ്രയോഗം:',
      prompt: 'Fix: "Happy marriage anniversary!"',
      correctAnswer: 'Happy wedding anniversary!',
      options: [
        'Happy wedding anniversary!',
        'Happy marriage anniversary!',
        'Happy marry anniversary!',
      ],
      tip: 'Say "wedding anniversary".',
    ),
    AdultCareerChallenge(
      title: 'Out of Station Trap',
      contextMl: 'സ്ഥലത്തില്ല എന്ന് പറയാൻ "Out of station" എന്നതിന് പകരം:',
      prompt: 'Fix: "Our manager is out of station."',
      correctAnswer: 'Our manager is out of town.',
      options: [
        'Our manager is out of town.',
        'Our manager is out of station.',
        'Our manager is outside station.',
      ],
      tip: '"Out of town" or "travelling" is natural modern English.',
    ),
    AdultCareerChallenge(
      title: 'Congratulations For Trap',
      contextMl: 'അഭിനന്ദിക്കുമ്പോൾ "Congratulations on" ഉപയോഗിക്കുക:',
      prompt: 'Fix: "Congratulations for your promotion!"',
      correctAnswer: 'Congratulations on your promotion!',
      options: [
        'Congratulations on your promotion!',
        'Congratulations for your promotion!',
        'Congratulations to your promotion!',
      ],
      tip: 'Always "congratulations on [achievement]".',
    ),
    AdultCareerChallenge(
      title: 'Reply Back Trap',
      contextMl: '"Reply"-ക്ക് ഒപ്പം "back" ആവശ്യമില്ല:',
      prompt: 'Fix: "Please reply back soon."',
      correctAnswer: 'Please reply soon.',
      options: [
        'Please reply soon.',
        'Please reply back soon.',
        'Please return reply.',
      ],
      tip: '"Reply" already includes "back".',
    ),
    AdultCareerChallenge(
      title: 'I Am Having Trap',
      contextMl: 'കൈവശം ഉണ്ട് എന്ന് പറയാൻ "I have" മതി:',
      prompt: 'Fix: "I am having 3 years experience."',
      correctAnswer: 'I have 3 years of experience.',
      options: [
        'I have 3 years of experience.',
        'I am having 3 years experience.',
        'I having 3 years experience.',
      ],
      tip: 'Use "I have" for possession, skills, and experience.',
    ),
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // STEP 12: Real-Life Office / Client Voice Roleplay
  // ─────────────────────────────────────────────────────────────────────────
  static const List<AdultCareerChallenge> _roleplayPoolA = [
    AdultCareerChallenge(
      title: 'Client Greeting',
      contextMl:
          'ക്ലൈന്റ് "Good morning! How are you today?" എന്ന് ചോദിക്കുന്നു. Tap to Speak അമർത്തി മറുപടി പറയൂ!',
      prompt: 'Client: "Good morning! How are you today?"',
      correctAnswer:
          'Good morning! I am doing great, thank you. How are you?',
      options: [],
      tip: 'Speak warmly and ask "How are you?" back.',
    ),
    AdultCareerChallenge(
      title: 'Joining a Zoom Meeting',
      contextMl: 'മീറ്റിംഗിൽ എല്ലാവരോടും സംസാരിക്കാൻ തുടങ്ങുമ്പോൾ:',
      prompt: 'Hi everyone, can you hear me clearly and see my screen?',
      correctAnswer: 'Hi everyone, can you hear me clearly and see my screen?',
      options: [],
      tip: 'Always confirm audio and screen visibility first.',
    ),
    AdultCareerChallenge(
      title: 'Client Greeting',
      contextMl: 'ഒരു ക്ലയന്റിനെ മീറ്റിംഗിൽ സ്വാഗതം ചെയ്യുമ്പോൾ:',
      prompt:
          'Welcome! Thank you for taking the time to meet with us today.',
      correctAnswer:
          'Welcome! Thank you for taking the time to meet with us today.',
      options: [],
      tip: 'A warm greeting sets a positive tone for the whole meeting.',
    ),
    AdultCareerChallenge(
      title: 'Asking for Help at Work',
      contextMl: 'സഹപ്രവർത്തകനോട് സഹായം ചോദിക്കുമ്പോൾ:',
      prompt:
          'Excuse me, do you have two minutes to help me check this formula?',
      correctAnswer:
          'Excuse me, do you have two minutes to help me check this formula?',
      options: [],
      tip: 'Asking for "two minutes" respects their time.',
    ),
    AdultCareerChallenge(
      title: 'Giving Daily Standup Update',
      contextMl: 'രാവിലത്തെ ടീം മീറ്റിംഗിൽ നിങ്ങളുടെ ഇന്നത്തെ പ്ലാൻ പറയുമ്പോൾ:',
      prompt:
          'Yesterday I finished the client deck, and today I will review the final numbers.',
      correctAnswer:
          'Yesterday I finished the client deck, and today I will review the final numbers.',
      options: [],
      tip: 'Keep daily updates short: Yesterday → Today → Any blocker.',
    ),
    AdultCareerChallenge(
      title: 'Hotel Check-In',
      contextMl: 'ബിസിനസ് ട്രിപ്പിൽ ഹോട്ടലിൽ ചെക്ക്-ഇൻ ചെയ്യുമ്പോൾ:',
      prompt:
          'Hello, I have a reservation under my name for two nights.',
      correctAnswer:
          'Hello, I have a reservation under my name for two nights.',
      options: [],
      tip: 'Pronounce "reservation" smoothly and clearly.',
    ),
    AdultCareerChallenge(
      title: 'Coffee Shop Networking',
      contextMl: 'പുതിയൊരു സഹപ്രവർത്തകനെ പരിചയപ്പെടുമ്പോൾ:',
      prompt: 'Hi, nice to meet you! Which team are you working with?',
      correctAnswer: 'Hi, nice to meet you! Which team are you working with?',
      options: [],
      tip: 'Open questions keep conversations flowing.',
    ),
    AdultCareerChallenge(
      title: 'Requesting Repeat on Call',
      contextMl: 'ഫോണിൽ പറഞ്ഞത് വ്യക്തമായില്ലെങ്കിൽ മാന്യമായി ചോദിക്കാൻ:',
      prompt:
          'Sorry, the audio broke up for a second. Could you please repeat that?',
      correctAnswer:
          'Sorry, the audio broke up for a second. Could you please repeat that?',
      options: [],
      tip: 'Much better than saying "What? Come again!".',
    ),
    AdultCareerChallenge(
      title: 'Restaurant Client Lunch',
      contextMl: 'ക്ലയന്റിനൊപ്പം ലഞ്ചിന് ഓർഡർ ചെയ്യുമ്പോൾ:',
      prompt: 'Could we have two glasses of water and the menu, please?',
      correctAnswer: 'Could we have two glasses of water and the menu, please?',
      options: [],
      tip: 'Polite requests always make a great impression.',
    ),
    AdultCareerChallenge(
      title: 'Doctor Clinic Visit',
      contextMl: 'ഡോക്ടറോട് അസുഖം പറയുമ്പോൾ:',
      prompt:
          'Hello doctor, I have had a mild fever and headache since yesterday.',
      correctAnswer:
          'Hello doctor, I have had a mild fever and headache since yesterday.',
      options: [],
      tip: 'Use "have had ... since" for ongoing symptoms.',
    ),
    AdultCareerChallenge(
      title: 'Bank Counter Request',
      contextMl: 'ബാങ്കിൽ അക്കൗണ്ട് കാര്യം ചോദിക്കുമ്പോൾ:',
      prompt:
          'Good morning, could you help me update my phone number on this account?',
      correctAnswer:
          'Good morning, could you help me update my phone number on this account?',
      options: [],
      tip: 'Start with a greeting + clear request.',
    ),
  ];

  static const List<AdultCareerChallenge> _roleplayPoolB = [
    AdultCareerChallenge(
      title: 'Quick Client Question',
      contextMl:
          'ക്ലൈന്റ് ചോദിക്കുന്നു: "Can we start the meeting now?" — Tap to Speak അമർത്തി മറുപടി പറയൂ!',
      prompt: 'Client: "Can we start the meeting now?"',
      correctAnswer: 'Yes, sure! I am ready. Please go ahead.',
      options: [],
      tip: 'A polite, confident yes keeps the conversation smooth.',
    ),
    AdultCareerChallenge(
      title: 'Sharing Opinion Politely',
      contextMl: 'മീറ്റിംഗിൽ നിങ്ങളുടെ അഭിപ്രായം പറയുമ്പോൾ:',
      prompt:
          'In my opinion, we can save time by automating the weekly report.',
      correctAnswer:
          'In my opinion, we can save time by automating the weekly report.',
      options: [],
      tip: '"In my opinion" is a clean, respectful opener.',
    ),
    AdultCareerChallenge(
      title: 'Buying Tech / Laptop',
      contextMl: 'ഷോപ്പിൽ ലാപ്ടോപ്പ് വാങ്ങാൻ ചോദിക്കുമ്പോൾ:',
      prompt:
          'I am looking for a lightweight laptop with good battery life for office work.',
      correctAnswer:
          'I am looking for a lightweight laptop with good battery life for office work.',
      options: [],
      tip: 'State your exact use-case clearly.',
    ),
    AdultCareerChallenge(
      title: 'Airport Check-In Desk',
      contextMl: 'എയർപോർട്ട് കൗണ്ടറിൽ സംസാരിക്കുമ്പോൾ:',
      prompt: 'Here is my passport and ticket. Could I have a window seat?',
      correctAnswer:
          'Here is my passport and ticket. Could I have a window seat?',
      options: [],
      tip: 'Short, polite requests work best at counters.',
    ),
    AdultCareerChallenge(
      title: 'Thanking a Mentor',
      contextMl: 'സഹായിച്ച സീനിയറിന് നന്ദി പറയുമ്പോൾ:',
      prompt:
          'Thank you for guiding me through that task. I learned a lot today.',
      correctAnswer:
          'Thank you for guiding me through that task. I learned a lot today.',
      options: [],
      tip: 'Appreciating colleagues builds strong workplace bonds.',
    ),
    AdultCareerChallenge(
      title: 'Confirming Next Steps',
      contextMl: 'മീറ്റിംഗ് അവസാനിക്കുമ്പോൾ അടുത്ത പടി ഉറപ്പിക്കാൻ:',
      prompt:
          'Just to confirm, I will send the updated file by 4 PM today.',
      correctAnswer:
          'Just to confirm, I will send the updated file by 4 PM today.',
      options: [],
      tip: '"Just to confirm..." prevents misunderstandings.',
    ),
    AdultCareerChallenge(
      title: 'Customer Support Call',
      contextMl: 'കസ്റ്റമർ കെയറിൽ വിളിക്കുമ്പോൾ:',
      prompt:
          'Hi, I am calling about my order number 405; it hasn’t arrived yet.',
      correctAnswer:
          'Hi, I am calling about my order number 405; it hasn’t arrived yet.',
      options: [],
      tip: 'Give the reference number right away.',
    ),
    AdultCareerChallenge(
      title: 'Asking for Directions',
      contextMl: 'പുതിയൊരു നഗരത്തിൽ വഴി ചോദിക്കുമ്പോൾ:',
      prompt: 'Excuse me, could you tell me the way to the nearest Metro station?',
      correctAnswer:
          'Excuse me, could you tell me the way to the nearest Metro station?',
      options: [],
      tip: 'Start with "Excuse me" and speak at a steady pace.',
    ),
    AdultCareerChallenge(
      title: 'Apologizing for Delay',
      contextMl: 'ഒരു ഡെലിവറി അല്ലെങ്കിൽ റിപ്പോർട്ട് അല്പം വൈകിയാൽ:',
      prompt:
          'Thank you for your patience. The report will be ready in 20 minutes.',
      correctAnswer:
          'Thank you for your patience. The report will be ready in 20 minutes.',
      options: [],
      tip: '"Thank you for your patience" sounds more positive than repeated sorries.',
    ),
    AdultCareerChallenge(
      title: 'Team Celebration',
      contextMl: 'ടീം ഒരു പ്രൊജക്റ്റ് വിജയിച്ചപ്പോൾ:',
      prompt: 'Great job everyone! That was a fantastic team effort.',
      correctAnswer: 'Great job everyone! That was a fantastic team effort.',
      options: [],
      tip: 'Celebrate wins with your team!',
    ),
    AdultCareerChallenge(
      title: 'Offering Help',
      contextMl: 'സഹപ്രവർത്തകനെ സഹായിക്കാൻ മുന്നോട്ട് വരുമ്പോൾ:',
      prompt: 'You look busy today. Let me know if I can help with anything.',
      correctAnswer:
          'You look busy today. Let me know if I can help with anything.',
      options: [],
      tip: 'Proactive help makes you stand out in any team.',
    ),
    AdultCareerChallenge(
      title: 'Weekend Farewell',
      contextMl: 'വെള്ളിയാഴ്ച വൈകുന്നേരം ഓഫീസിൽ നിന്ന് ഇറങ്ങുമ്പോൾ:',
      prompt: 'Have a great weekend everyone! See you on Monday.',
      correctAnswer: 'Have a great weekend everyone! See you on Monday.',
      options: [],
      tip: 'Friendly closings end the week on a high note.',
    ),
    AdultCareerChallenge(
      title: 'Salary / Appraisal Intro',
      contextMl: 'അപ്രൈസൽ മീറ്റിംഗിൽ സംസാരിക്കുമ്പോൾ:',
      prompt:
          'I have taken on extra client calls this year and improved our response time.',
      correctAnswer:
          'I have taken on extra client calls this year and improved our response time.',
      options: [],
      tip: 'Speak about measurable impact with confidence.',
    ),
  ];
}
