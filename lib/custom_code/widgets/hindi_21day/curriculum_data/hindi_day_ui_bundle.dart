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

class HindiDayUiBundle {
  final int day;
  final String themeTitle;
  final String grammarTitle;
  final String patternExamTitle;
  final List<EssentialWordModel> spellingWords;
  final List<SentenceChallengeRound> sentenceRounds;
  final List<Map<String, String>> vocabCheckpoints;
  final DaySpokenSimulatorPlan spokenPlan;
  final DayUsefulPhrases usefulPhrases;
  final List<Map<String, dynamic>> readingPassages;
  final List<VerbTimelineItem> verbTimelines;
  final List<ChatReplyScenario> chatReplyScenarios;
  final List<NegativeSentenceRound> negativeRounds;
  final List<MiniSpeechTopic> miniSpeechTopics;
  final SecretKeyMnemonic secretKey;
  final List<({String q, List<String> opts, int ans})> secretDrills;
  final List<HouseShieldQuestion> houseAttackQuestions;

  const HindiDayUiBundle({
    required this.day,
    required this.themeTitle,
    required this.grammarTitle,
    required this.patternExamTitle,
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
    required this.secretKey,
    required this.secretDrills,
    required this.houseAttackQuestions,
  });
}
