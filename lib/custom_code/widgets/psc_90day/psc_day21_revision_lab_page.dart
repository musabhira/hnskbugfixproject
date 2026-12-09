import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'psc_90day_curriculum_data.dart';

/// ✍️🎙️ Step 21 for Kerala PSC Aspirants:
/// Combines Mains/Descriptive Short-Note Writing Practice (with Model Answer compare)
/// and Oral Voice Recall (TTS Listen + STT Speak) on the day's PSC topic.
class PscDay21RevisionLabPage extends StatefulWidget {
  final int day;
  final VoidCallback? onStepCompleted;

  const PscDay21RevisionLabPage({
    super.key,
    required this.day,
    this.onStepCompleted,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    VoidCallback? onStepCompleted,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PscDay21RevisionLabPage(
          day: day,
          onStepCompleted: onStepCompleted,
        ),
      ),
    );
  }

  @override
  State<PscDay21RevisionLabPage> createState() =>
      _PscDay21RevisionLabPageState();
}

class _PscDay21RevisionLabPageState extends State<PscDay21RevisionLabPage> {
  final TextEditingController _noteCtrl = TextEditingController();
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _speech = stt.SpeechToText();

  late final PscFactItem _topic;
  bool _showModelAnswer = false;
  bool _speechAvailable = false;
  bool _isListening = false;
  String _spokenText = '';

  @override
  void initState() {
    super.initState();
    final items = Psc90DayCurriculumData.getItemsForStep(
      widget.day,
      PscStepMode.conceptStory,
    );
    _topic = items.isNotEmpty
        ? items.first
        : const PscFactItem(
            title: 'കേരള PSC പ്രധാന ആശയം',
            factMl: 'ഇന്ന് പഠിച്ച പ്രധാന വസ്തുതകളും വർഷങ്ങളും 2–3 വരികളിൽ എഴുതുക.',
            prompt: 'ഇന്നത്തെ വിഷയം സംഗ്രഹിക്കുക.',
            answer: 'സംഗ്രഹം',
            options: ['സംഗ്രഹം'],
            tipMl: 'പ്രധാന വർഷങ്ങളും പേരുകളും മനസ്സിൽ ഉറപ്പിക്കുക.',
          );
    _initAudio();
    _loadSavedNote();
  }

  Future<void> _initAudio() async {
    try {
      await _tts.setLanguage('ml-IN');
      await _tts.setSpeechRate(0.42);
    } catch (_) {}
    try {
      _speechAvailable = await _speech.initialize();
    } catch (_) {
      _speechAvailable = false;
    }
  }

  Future<void> _loadSavedNote() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString('pm_psc_day_${widget.day}_note') ?? '';
      if (saved.isNotEmpty && mounted) {
        _noteCtrl.text = saved;
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    _tts.stop();
    try {
      _speech.stop();
    } catch (_) {}
    super.dispose();
  }

  Future<void> _speakTopic() async {
    HapticFeedback.selectionClick();
    try {
      await _tts.stop();
      await _tts.setLanguage('ml-IN');
      await _tts.speak('${_topic.title}. ${_topic.factMl}');
    } catch (_) {}
  }

  Future<void> _toggleListen() async {
    HapticFeedback.mediumImpact();
    if (_isListening) {
      try {
        await _speech.stop();
      } catch (_) {}
      if (mounted) setState(() => _isListening = false);
      return;
    }
    if (!_speechAvailable) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Voice mic not available on this device'),
          ),
        );
      }
      return;
    }
    setState(() => _isListening = true);
    try {
      await _speech.listen(
        localeId: 'ml_IN',
        onResult: (res) {
          if (!mounted) return;
          setState(() {
            _spokenText = res.recognizedWords;
            if (res.finalResult) _isListening = false;
          });
        },
      );
    } catch (_) {
      if (mounted) setState(() => _isListening = false);
    }
  }

  Future<void> _completeStep() async {
    HapticFeedback.heavyImpact();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'pm_psc_day_${widget.day}_note',
        _noteCtrl.text.trim(),
      );
    } catch (_) {}
    widget.onStepCompleted?.call();
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final examName = PocketPscExamCatalog.currentExam.title;
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '✍️🎙️ Day ${widget.day} PSC Writing & Voice',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF131C2E),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.45)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$examName • Day ${widget.day} Topic',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF38BDF8),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _topic.title,
                    style: GoogleFonts.notoSansMalayalam(
                      color: Colors.white,
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _topic.prompt,
                    style: GoogleFonts.notoSansMalayalam(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // 1. Writing section
            Text(
              '✍️ 1. Mains / Short-Note Writing Practice',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFDE68A),
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _noteCtrl,
              maxLines: 4,
              style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white, fontSize: 13.5, height: 1.45),
              decoration: InputDecoration(
                hintText:
                    'ഈ വിഷയത്തെക്കുറിച്ച് നിങ്ങൾക്കറിയാവുന്ന 2–3 പ്രധാന പോയിന്റുകൾ എഴുതൂ...',
                hintStyle: GoogleFonts.notoSansMalayalam(
                    color: Colors.white38, fontSize: 12.5),
                filled: true,
                fillColor: const Color(0xFF131C2E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.white12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () =>
                    setState(() => _showModelAnswer = !_showModelAnswer),
                icon: Icon(
                  _showModelAnswer
                      ? Icons.visibility_off_rounded
                      : Icons.lightbulb_outline_rounded,
                  color: const Color(0xFFFBBF24),
                  size: 18,
                ),
                label: Text(
                  _showModelAnswer ? 'Hide Model Answer' : 'Show Model Answer',
                  style: GoogleFonts.outfit(
                      color: const Color(0xFFFBBF24),
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
            if (_showModelAnswer)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF064E3B).withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF10B981)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '✅ ${_topic.factMl}',
                      style: GoogleFonts.notoSansMalayalam(
                          color: Colors.white, fontSize: 13, height: 1.45),
                    ),
                    if (_topic.tipMl.trim().isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '💡 ${_topic.tipMl}',
                        style: GoogleFonts.notoSansMalayalam(
                            color: const Color(0xFFA7F3D0), fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: 10),
            // 2. Voice Recall section
            Text(
              '🎙️ 2. Voice Recall & Interview Prep',
              style: GoogleFonts.outfit(
                color: const Color(0xFF7DD3FC),
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _speakTopic,
                    icon: const Icon(Icons.volume_up_rounded, size: 18),
                    label: const Text('Listen Fact'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF38BDF8),
                      side: const BorderSide(color: Color(0xFF38BDF8)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _toggleListen,
                    icon: Icon(
                        _isListening ? Icons.stop_rounded : Icons.mic_rounded,
                        size: 18),
                    label: Text(_isListening ? 'Stop Mic' : 'Speak Recall'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isListening
                          ? const Color(0xFFEF4444)
                          : const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
            if (_spokenText.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '🗣️ "$_spokenText"',
                  style: GoogleFonts.notoSansMalayalam(
                      color: Colors.white, fontSize: 13),
                ),
              ),
            ],
            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: _completeStep,
              icon: const Icon(Icons.check_circle_rounded, size: 20),
              label: Text(
                'Complete Day ${widget.day} ✓',
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900, fontSize: 15),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
