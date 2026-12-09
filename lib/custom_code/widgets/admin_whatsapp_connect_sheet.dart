import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '/backend/supabase/supabase.dart';
import 'admin_auth_service.dart';

/// 🔐 Master-Admin-Only (musabthonippadam@gmail.com) WhatsApp Connect Bottom Sheet.
/// Lets the admin inspect the user's phone/language, pick a localized template
/// (Welcome + Community Link, Payment/VIP Issue Help, ₹99 VIP Offer, Doubt Support),
/// edit if needed, and jump straight to WhatsApp.
class AdminWhatsAppConnectSheet extends StatefulWidget {
  final String targetUserId;
  final String? targetUserName;

  const AdminWhatsAppConnectSheet({
    super.key,
    required this.targetUserId,
    this.targetUserName,
  });

  static Future<void> show(
    BuildContext context, {
    required String targetUserId,
    String? targetUserName,
  }) async {
    if (!AdminAuthService.isCurrentMasterAdmin()) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AdminWhatsAppConnectSheet(
        targetUserId: targetUserId,
        targetUserName: targetUserName,
      ),
    );
  }

  @override
  State<AdminWhatsAppConnectSheet> createState() =>
      _AdminWhatsAppConnectSheetState();
}

class _AdminWhatsAppConnectSheetState extends State<AdminWhatsAppConnectSheet> {
  static const String _communityLink =
      'https://chat.whatsapp.com/HqRgqeHEQVm6LoZ7L8dO6r';

  bool _loading = true;
  String _userName = 'Friend';
  String _selectedLang = 'ml'; // ml, ta, te, hi, en
  int _selectedTemplate = 0; // 0: Welcome+Community, 1: VIP/Payment, 2: ₹99 Offer, 3: Support
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _msgCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.targetUserName != null &&
        widget.targetUserName!.trim().isNotEmpty) {
      _userName = widget.targetUserName!.trim();
    }
    _loadUserProfile();
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadUserProfile() async {
    try {
      final row = await SupaFlow.client
          .from('profile')
          .select('name, phone_no, native_language')
          .eq('id', widget.targetUserId)
          .maybeSingle();

      if (row != null) {
        final name = row['name']?.toString().trim() ?? '';
        if (name.isNotEmpty) _userName = name;
        final phone = row['phone_no']?.toString().trim() ?? '';
        _phoneCtrl.text = phone;
        final native =
            row['native_language']?.toString().trim().toLowerCase() ?? '';
        _selectedLang = _detectLang(native, phone);
      }
    } catch (_) {}
    if (!mounted) return;
    _applyTemplate();
    setState(() => _loading = false);
  }

  String _detectLang(String native, String phone) {
    if (native.contains('tamil')) return 'ta';
    if (native.contains('telugu')) return 'te';
    if (native.contains('hindi')) return 'hi';
    if (native.contains('malayalam')) return 'ml';
    if (native.contains('english')) return 'en';
    final digits = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.startsWith('+91') ||
        (digits.length == 10 && RegExp(r'^[6-9]').hasMatch(digits))) {
      return 'ml';
    }
    return 'en';
  }

  String _formatWaDigits(String raw) {
    final withPlus = raw.replaceAll(RegExp(r'[^0-9+]'), '');
    final plain = withPlus.replaceAll('+', '');
    if (withPlus.startsWith('+')) return plain;
    if (plain.length == 10) return '91$plain';
    if (plain.startsWith('0') && plain.length == 11) {
      return '91${plain.substring(1)}';
    }
    return plain;
  }

  void _applyTemplate() {
    _msgCtrl.text = _buildTemplateText(_selectedLang, _selectedTemplate);
  }

  String _buildTemplateText(String lang, int idx) {
    final name = _userName;
    if (lang == 'ta') {
      switch (idx) {
        case 0:
          return 'வணக்கம் $name! 👋 PoketMates Admin பேசுகிறேன்.\n\n'
              'PoketMates மூலம் தினசரி பயிற்சி மற்றும் அப்டேட்களைப் பெறலாம். எங்கள் அதிகாரப்பூர்வ WhatsApp கம்யூனிட்டியில் இணையுங்கள்:\n'
              '$_communityLink\n\n'
              'ஏதேனும் சந்தேகங்கள் இருந்தால் இங்கே கேட்கலாம்! ✨';
        case 1:
          return 'வணக்கம் $name! 👋 PoketMates Admin.\n\n'
              'நீங்கள் Premium/VIP எடுக்க முயற்சித்தபோது பணம் கழிந்து VIP ஆக்டிவ் ஆகவில்லையா? '
              'தயவுசெய்து Payment screenshot அனுப்புங்கள் — உடனே VIP ஆக்டிவ் செய்து தருகிறோம்! 🤝';
        case 2:
          return 'வணக்கம் $name! 👋 PoketMates-ல் வெறும் ₹99-க்கு Ads இல்லாத VIP Premium கிடைக்கும்!\n\n'
              'எல்லா பாடங்களையும் அன்லாக் செய்ய விருப்பமா? இங்கே Reply செய்யுங்கள், உடனே உதவுகிறோம்! 👑';
        default:
          return 'வணக்கம் $name! 👋 PoketMates Admin இங்கே.\n\n'
              'ஆப் பயன்படுத்துவதில் ஏதேனும் சந்தேகம் அல்லது உதவி தேவையா? தயங்காமல் இங்கே மெசேஜ் செய்யுங்கள்! 💬';
      }
    }
    if (lang == 'te') {
      switch (idx) {
        case 0:
          return 'నమస్కారం $name! 👋 PoketMates Admin మాట్లాడుతున్నాను.\n\n'
              'డైలీ అప్‌డేట్స్ మరియు లెర్నింగ్ కోసం మా అధికారిక WhatsApp కమ్యూనిటీలో జాయిన్ అవ్వండి:\n'
              '$_communityLink\n\n'
              'ఏవైనా సందేహాలు ఉంటే ఇక్కడే అడగండి! ✨';
        case 1:
          return 'నమస్కారం $name! 👋 PoketMates Admin.\n\n'
              'Premium/VIP తీసుకునేటప్పుడు డబ్బు కట్ అయ్యి VIP యాక్టివ్ అవ్వలేదా? '
              'దయచేసి Payment screenshot పంపండి — వెంటనే VIP యాక్టివ్ చేస్తాము! 🤝';
        case 2:
          return 'నమస్కారం $name! 👋 PoketMates లో కేవలం ₹99 కి Ad-Free VIP Premium లభిస్తుంది!\n\n'
              'అన్ని రోజులు అన్‌లాక్ చేయాలనుకుంటే ఇక్కడ Reply చేయండి! 👑';
        default:
          return 'నమస్కారం $name! 👋 PoketMates Admin.\n\n'
              'యాప్‌లో ఏదైనా సందేహం లేదా సహాయం కావాలా? ఇక్కడ మెసేజ్ చేయండి! 💬';
      }
    }
    if (lang == 'hi') {
      switch (idx) {
        case 0:
          return 'नमस्ते $name! 👋 मैं PoketMates Admin बोल रहा हूँ।\n\n'
              'PoketMates की डेली अपडेट्स और प्रैक्टिस के लिए हमारे ऑफिशियल WhatsApp कम्युनिटी से जुड़ें:\n'
              '$_communityLink\n\n'
              'कोई भी सवाल हो तो बेझिझक पूछें! ✨';
        case 1:
          return 'नमस्ते $name! 👋 PoketMates Admin.\n\n'
              'क्या Premium/VIP लेते समय पेमेंट कट गया और VIP एक्टिव नहीं हुआ? '
              'कृपया अपना Payment screenshot यहाँ भेजें — हम अभी VIP एक्टिव कर देंगे! 🤝';
        case 2:
          return 'नमस्ते $name! 👋 PoketMates में सिर्फ ₹99 में Ad-Free VIP Premium उपलब्ध है!\n\n'
              'अनलॉक करने के लिए यहाँ Reply करें, मैं तुरंत मदद करूँगा! 👑';
        default:
          return 'नमस्ते $name! 👋 PoketMates Admin.\n\n'
              'ऐप इस्तेमाल करने में कोई भी दिक्कत या डाउट हो तो यहाँ मैसेज करें! 💬';
      }
    }
    if (lang == 'en') {
      switch (idx) {
        case 0:
          return 'Hi $name! 👋 PoketMates Admin here.\n\n'
              'PoketMates helps you practice daily with interactive tasks & community hubs. Join our official WhatsApp Community for daily updates:\n'
              '$_communityLink\n\n'
              'Feel free to ask any doubts anytime! ✨';
        case 1:
          return 'Hi $name! 👋 PoketMates Admin here.\n\n'
              'Did you try upgrading to Premium/VIP and face a payment issue where VIP didn\'t activate? '
              'Please share your payment screenshot here — I will fix and activate it immediately! 🤝';
        case 2:
          return 'Hi $name! 👋 Unlock Ad-Free VIP Premium on PoketMates for just ₹99!\n\n'
              'Reply here if you\'d like help activating full access! 👑';
        default:
          return 'Hi $name! 👋 PoketMates Admin here.\n\n'
              'Do you have any doubts or need help with anything in the app? Message me here anytime! 💬';
      }
    }
    // Malayalam default (ml)
    switch (idx) {
      case 0:
        return 'നമസ്കാരം $name! 👋 PoketMates അഡ്മിൻ ആണ്.\n\n'
            'PoketMates-ൽ നിങ്ങൾക്ക് ദിവസവും പ്രാക്ടീസ് ചെയ്യാനും അപ്‌ഡേറ്റുകൾ ലഭിക്കാനും ഞങ്ങളുടെ ഒഫീഷ്യൽ WhatsApp കമ്മ്യൂണിറ്റിയിൽ ജോയിൻ ചെയ്യൂ:\n'
            '$_communityLink\n\n'
            'എന്തെങ്കിലും സംശയങ്ങൾ ഉണ്ടെങ്കിൽ ഇവിടെ ചോദിക്കാം! ✨';
      case 1:
        return 'നമസ്കാരം $name! 👋 PoketMates അഡ്മിൻ ആണ്.\n\n'
            'പ്രീമിയം/VIP എടുക്കാൻ നോക്കിയപ്പോൾ പണം കട്ടായിട്ടും VIP ആക്ടീവ് ആകാത്ത പ്രശ്നമുണ്ടോ? '
            'ദയവായി Payment screenshot ഇവിടെ അയക്കൂ — ഇപ്പോൾ തന്നെ VIP ആക്ടീവ് ചെയ്തു തരാം! 🤝';
      case 2:
        return 'നമസ്കാരം $name! 👋 PoketMates-ൽ വെറും ₹99-ന് Ads ഇല്ലാതെ എല്ലാ ദിവസങ്ങളും അൺലോക്ക് ചെയ്യുന്ന VIP Premium ലഭിക്കും!\n\n'
            'പ്രീമിയം എടുക്കാനോ സംശയങ്ങൾക്കോ ഇവിടെ മറുപടി നൽകൂ! 👑';
      default:
        return 'നമസ്കാരം $name! 👋 PoketMates അഡ്മിൻ ആണ്.\n\n'
            'ആപ്പിൽ എന്തെങ്കിലും സഹായമോ സംശയങ്ങളോ ഉണ്ടെങ്കിൽ നേരെ ഇവിടെ മെസ്സേജ് അയക്കാം! 💬';
    }
  }

  Future<void> _launchWhatsApp() async {
    final waDigits = _formatWaDigits(_phoneCtrl.text.trim());
    if (waDigits.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid phone number first'),
          backgroundColor: Color(0xFFEF4444),
        ),
      );
      return;
    }
    final msg = _msgCtrl.text.trim();
    final uri = Uri.parse(
      'https://wa.me/$waDigits?text=${Uri.encodeComponent(msg)}',
    );
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    const langs = [
      ('ml', 'Malayalam'),
      ('ta', 'Tamil'),
      ('te', 'Telugu'),
      ('hi', 'Hindi'),
      ('en', 'English'),
    ];
    const templates = [
      '👋 Welcome + Community',
      '💳 VIP / Payment Fix',
      '👑 ₹99 VIP Offer',
      '💬 Doubt Support',
    ];

    return Container(
      padding: EdgeInsets.fromLTRB(18, 14, 18, 18 + bottomInset),
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: Color(0xFF25D366), width: 1.5)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366).withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.chat_rounded,
                      color: Color(0xFF4ADE80), size: 22),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin WhatsApp Connect',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Direct support & sales for $_userName',
                        style: GoogleFonts.inter(
                          color: Colors.white60,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: Colors.white54),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFF4ADE80)),
                ),
              )
            else ...[
              // Phone number row
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _phoneCtrl,
                      keyboardType: TextInputType.phone,
                      style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600),
                      decoration: InputDecoration(
                        labelText: 'User WhatsApp Number',
                        labelStyle: GoogleFonts.inter(
                            color: Colors.white54, fontSize: 12),
                        hintText: 'e.g. +919876543210',
                        hintStyle: GoogleFonts.inter(
                            color: Colors.white30, fontSize: 12),
                        filled: true,
                        fillColor: const Color(0xFF1E293B),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Color(0xFF334155)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Copy Number',
                    onPressed: () {
                      final p = _phoneCtrl.text.trim();
                      if (p.isEmpty) return;
                      Clipboard.setData(ClipboardData(text: p));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Copied $p')),
                      );
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF1E293B),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.copy_rounded,
                        color: Colors.white70, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Language selector
              Text(
                'Language',
                style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final (code, label) in langs)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(label,
                              style: GoogleFonts.inter(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: _selectedLang == code
                                      ? Colors.black
                                      : Colors.white70)),
                          selected: _selectedLang == code,
                          selectedColor: const Color(0xFF4ADE80),
                          backgroundColor: const Color(0xFF1E293B),
                          onSelected: (_) {
                            setState(() {
                              _selectedLang = code;
                              _applyTemplate();
                            });
                          },
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Template selector
              Text(
                'Quick Message Template',
                style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: List.generate(templates.length, (i) {
                  final active = _selectedTemplate == i;
                  return ChoiceChip(
                    label: Text(templates[i],
                        style: GoogleFonts.inter(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: active ? Colors.black : Colors.white)),
                    selected: active,
                    selectedColor: const Color(0xFFFBBF24),
                    backgroundColor: const Color(0xFF1E293B),
                    onSelected: (_) {
                      setState(() {
                        _selectedTemplate = i;
                        _applyTemplate();
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _msgCtrl,
                maxLines: 5,
                style: GoogleFonts.inter(
                    color: Colors.white, fontSize: 12.5, height: 1.4),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  contentPadding: const EdgeInsets.all(12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF334155)),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: _launchWhatsApp,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: Text(
                  'Open WhatsApp & Send',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
