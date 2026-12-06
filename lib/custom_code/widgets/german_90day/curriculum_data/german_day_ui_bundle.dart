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

/// Step badge metadata for the 14-step German Open-World Adventure (Days 3–30)
class GermanStepBadgeMeta {
  final String title;
  final String emoji;
  final Color color;

  const GermanStepBadgeMeta(this.title, this.emoji, this.color);
}

/// Complete 14-step English-UI curriculum bundle for a German Day (Days 3–30)
class GermanDayUiBundle {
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

  const GermanDayUiBundle({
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

  GermanStepBadgeMeta stepMeta(int step) {
    switch (step) {
      case 1:
        return GermanStepBadgeMeta(step1Title, '⌨️', const Color(0xFFFFCE00));
      case 2:
        return const GermanStepBadgeMeta(
            'German Sentence Builder', '🧩', Color(0xFF00E5FF));
      case 3:
        return GermanStepBadgeMeta(step3Title, '🚗', const Color(0xFF38BDF8));
      case 4:
        return const GermanStepBadgeMeta(
            'Spoken German Practice', '🎙️', Color(0xFFF59E0B));
      case 5:
        return const GermanStepBadgeMeta(
            'Useful German Phrases', '💬', Color(0xFF06B6D4));
      case 6:
        return const GermanStepBadgeMeta(
            'German Reading', '📖', Color(0xFF10B981));
      case 7:
        return const GermanStepBadgeMeta(
            'German Verb', '⏳', Color(0xFFFF9100));
      case 8:
        return const GermanStepBadgeMeta(
            'German Chat Reply', '💬', Color(0xFF00E676));
      case 9:
        return const GermanStepBadgeMeta(
            'German Negative', '🔄', Color(0xFF38BDF8));
      case 10:
        return const GermanStepBadgeMeta(
            'German Speech', '🎙️', Color(0xFFEC4899));
      case 11:
        return GermanStepBadgeMeta(
            step11Title, '📜', const Color(0xFFFFD700));
      case 12:
        return const GermanStepBadgeMeta(
            'German House Attack', '⚔️', Color(0xFFEF4444));
      case 13:
        return GermanStepBadgeMeta(
            step13Title, '🧩', Color(0xFF60A5FA));
      case 14:
      default:
        return const GermanStepBadgeMeta(
            'German Speak Practice', '🎙️', Color(0xFFA855F7));
    }
  }
}
