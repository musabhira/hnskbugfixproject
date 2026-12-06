import 'package:flutter/material.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/games/sentence_builder_flame_game.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/games/pocket_essential_spelling_game_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/curriculum_data/pocket_90day_useful_phrases_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_secret_keys_vault.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/spoken/pocket_90day_spoken_simulator_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/curriculum_data/pocket_90day_verb_timeline_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_chat_reply_builder_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_negative_sentence_builder_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_mini_speech_practice_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';

/// Step badge metadata for the 14-step Arabic Open-World Adventure (Days 3–10)
class ArabicStepBadgeMeta {
  final String title;
  final String emoji;
  final Color color;

  const ArabicStepBadgeMeta(this.title, this.emoji, this.color);
}

/// Complete 14-step English-UI curriculum bundle for an Arabic Day (Days 3–10)
class ArabicDayUiBundle {
  final int day;
  final String step1Title;
  final String step3Title;
  final String step11Title;
  final String step13Title;
  final List<EssentialWordModel> spellingWords;
  final List<SentenceChallengeRound> sentenceRounds;
  final List<Map<String, dynamic>> vocabCheckpoints;
  final DaySpokenSimulatorPlan spokenPlan;
  final DayUsefulPhrases usefulPhrases;
  final List<Map<String, dynamic>> readingPassages;
  final List<VerbTimelineItem> verbTimelines;
  final List<ChatReplyScenario> chatReplyScenarios;
  final List<NegativeSentenceRound> negativeRounds;
  final List<MiniSpeechTopic> miniSpeechTopics;
  final List<VerbTimelineItem> grammarTimelines;
  final SecretKeyMnemonic secretKey;
  final List<({String q, List<String> opts, int ans})> secretDrills;
  final List<HouseShieldQuestion> houseAttackQuestions;

  const ArabicDayUiBundle({
    required this.day,
    required this.step1Title,
    required this.step3Title,
    required this.step11Title,
    required this.step13Title,
    required this.spellingWords,
    required this.sentenceRounds,
    required this.vocabCheckpoints,
    required this.spokenPlan,
    required this.usefulPhrases,
    required this.readingPassages,
    required this.verbTimelines,
    required this.chatReplyScenarios,
    required this.negativeRounds,
    required this.miniSpeechTopics,
    required this.grammarTimelines,
    required this.secretKey,
    required this.secretDrills,
    required this.houseAttackQuestions,
  });

  ArabicStepBadgeMeta stepMeta(int step) {
    switch (step) {
      case 1:
        return ArabicStepBadgeMeta(step1Title, '⌨️', const Color(0xFFFFCE00));
      case 2:
        return const ArabicStepBadgeMeta(
            'Arabic Sentence Builder', '🧩', Color(0xFF00E5FF));
      case 3:
        return ArabicStepBadgeMeta(step3Title, '🚗', const Color(0xFF38BDF8));
      case 4:
        return const ArabicStepBadgeMeta(
            'Spoken Arabic Practice', '🎙️', Color(0xFFF59E0B));
      case 5:
        return const ArabicStepBadgeMeta(
            'Useful Arabic Phrases', '💬', Color(0xFF06B6D4));
      case 6:
        return const ArabicStepBadgeMeta(
            'Arabic Reading', '📖', Color(0xFF10B981));
      case 7:
        return const ArabicStepBadgeMeta(
            'Arabic Verb', '⏳', Color(0xFFFF9100));
      case 8:
        return const ArabicStepBadgeMeta(
            'Arabic Chat Reply', '💬', Color(0xFF00E676));
      case 9:
        return const ArabicStepBadgeMeta(
            'Arabic Negative', '🔄', Color(0xFF38BDF8));
      case 10:
        return const ArabicStepBadgeMeta(
            'Arabic Speech', '🎙️', Color(0xFFEC4899));
      case 11:
        return ArabicStepBadgeMeta(
            step11Title, '📜', const Color(0xFFFFD700));
      case 12:
        return const ArabicStepBadgeMeta(
            'Arabic House Attack', '⚔️', Color(0xFFEF4444));
      case 13:
        return ArabicStepBadgeMeta(
            step13Title, '🧩', const Color(0xFF60A5FA));
      case 14:
      default:
        return const ArabicStepBadgeMeta(
            'Arabic Speak Practice', '🎙️', Color(0xFFA855F7));
    }
  }
}
