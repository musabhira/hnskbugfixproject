import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/services/psc_question_bank_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_day1_category_syllabi.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_day1_kerala_history_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_study_plan.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Every exam category that a learner can select, plus 'LDC Mains'.
List<String> _allCategories() => {
      for (final c in PocketPscExamCatalog.categories)
        for (final e in c.exams) e.category,
      'LDC Mains',
    }.toList();

const _chapterSteps = [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17];

List<KeralaHistoryQuizQ> _readBank(String file) {
  final bytes = File('assets/curriculum/$file').readAsBytesSync();
  return PscQuestionBankService.decodeBankJson(
      utf8.decode(gzip.decode(bytes)));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('every selectable exam category has its own 18-topic, 6-phase plan', () {
    for (final cat in _allCategories()) {
      expect(PscStudyPlan.hasCategory(cat), isTrue, reason: cat);
      final topics = PscStudyPlan.topicsFor(cat);
      final phases = PscStudyPlan.phasesFor(cat);
      expect(topics, hasLength(18), reason: cat);
      expect(phases, hasLength(6), reason: cat);
      for (final t in topics) {
        expect(PscStudyPlan.subjectLabels.containsKey(t.subject), isTrue,
            reason: '$cat → ${t.titleEn} has unknown subject ${t.subject}');
      }
      for (final p in phases) {
        expect(p.focus, isNotEmpty, reason: '$cat ${p.titleEn}');
        for (final i in p.focus) {
          expect(i, inInclusiveRange(0, 17), reason: '$cat ${p.titleEn}');
        }
      }
    }
  });

  test('each day has 14 distinct chapter topics, phase focus first, and the '
      '90 days cover the whole syllabus', () {
    for (final cat in _allCategories()) {
      final seen = <int>{};
      for (int day = 1; day <= 90; day++) {
        final order = PscStudyPlan.topicOrderForDay(cat, day);
        expect(order, hasLength(PscStudyPlan.chapterSlotsPerDay),
            reason: '$cat D$day');
        expect(order.toSet(), hasLength(order.length), reason: '$cat D$day');
        final focus = PscStudyPlan.phaseForDay(cat, day).focus.toSet();
        expect(order.take(focus.length).toSet(), focus,
            reason: '$cat D$day must open with its phase focus topics');
        seen.addAll(order);
      }
      expect(seen, hasLength(18), reason: '$cat: every topic scheduled');
    }
  });

  test('chapter title and chapter subject come from the same plan topic', () {
    for (final cat in _allCategories()) {
      for (int day = 1; day <= 90; day++) {
        for (final step in _chapterSteps) {
          final topic = PscStudyPlan.topicForStep(cat, day, step);
          final ch = PscCategoryDay1Syllabi.getChapterForDayAndCategory(
              day: day, category: cat, chapter: step)!;
          expect(ch.subject, topic.subject, reason: '$cat D$day S$step');
          expect(ch.tags, topic.tags, reason: '$cat D$day S$step');
          expect(ch.titleEn.endsWith(topic.titleEn), isTrue,
              reason: '$cat D$day S$step: "${ch.titleEn}"');
          expect(ch.titleMl.endsWith(topic.titleMl), isTrue,
              reason: '$cat D$day S$step');
        }
      }
    }
  });

  test('compiled .json.gz banks are well-formed and tagged', () {
    final files = Directory('assets/curriculum')
        .listSync()
        .whereType<File>()
        .map((f) => f.uri.pathSegments.last)
        .where((n) => n.startsWith('psc_') && n.endsWith('.json.gz'))
        .toList();
    expect(files, contains('psc_common.json.gz'));
    var total = 0;
    var bytes = 0;
    for (final f in files) {
      bytes += File('assets/curriculum/$f').lengthSync();
      for (final q in _readBank(f)) {
        total++;
        expect(PscStudyPlan.subjectLabels.containsKey(q.subject), isTrue,
            reason: '$f: ${q.questionEn}');
        expect(q.options, hasLength(4), reason: '$f: ${q.questionEn}');
        expect(q.options.toSet(), hasLength(4), reason: '$f: ${q.questionEn}');
        expect(q.correctIndex, inInclusiveRange(0, 3));
        expect(q.questionEn.trim(), isNotEmpty);
        expect(q.questionMl.trim(), isNotEmpty);
      }
    }
    expect(total, greaterThan(1500));
    // Keep the bundled PSC banks small (they were ~480 KB of templates).
    expect(bytes, lessThan(300 * 1024));
  });

  test('every chapter step of every exam serves 20 questions of its own '
      'subject only (no Maths in non-Maths chapters)', () async {
    for (final cat in _allCategories()) {
      for (final day in [1, 2, 16, 31, 46, 61, 76, 90]) {
        for (final step in _chapterSteps) {
          final topic = PscStudyPlan.topicForStep(cat, day, step);
          final qs = await PscQuestionBankService.getNonRepeatingMcqs(
            category: cat,
            day: day,
            chapter: step,
            basePool: const [],
            count: 20,
            subject: topic.subject,
            tags: topic.tags,
          );
          final where = '$cat D$day S$step ${topic.titleEn}';
          expect(qs, hasLength(20), reason: where);
          expect(qs.map((q) => q.questionEn).toSet(), hasLength(20),
              reason: '$where: duplicates inside one chapter');
          if (topic.subject != PscStudyPlan.mixedSubject) {
            for (final q in qs) {
              expect(q.subject, topic.subject,
                  reason: '$where got "${q.questionEn}" (${q.subject})');
            }
          }
          if (topic.tags.isNotEmpty) {
            expect(qs.first.tag, isIn(topic.tags),
                reason: '$where should open with a tag-matched question');
          }
        }
      }
    }
  });

  test('seen questions are skipped, then the subject repeats instead of '
      'switching to another subject', () async {
    const cat = 'Devaswom';
    final first = await PscQuestionBankService.getNonRepeatingMcqs(
        category: cat, day: 1, chapter: 4, basePool: const [],
        subject: 'dev', tags: const ['boards']);
    await PscQuestionBankService.markQuestionsSeen(cat, first);
    final second = await PscQuestionBankService.getNonRepeatingMcqs(
        category: cat, day: 1, chapter: 4, basePool: const [],
        subject: 'dev', tags: const ['boards']);
    final devTotal = [
      ..._readBank('psc_devaswom.json.gz'),
      ..._readBank('psc_common.json.gz'),
    ].where((q) => q.subject == 'dev').length;
    final unseenLeft = devTotal - first.length;
    final repeats = second
        .map((q) => q.questionEn)
        .toSet()
        .intersection(first.map((q) => q.questionEn).toSet());
    // All still-unseen questions come first; only the shortfall repeats.
    expect(repeats.length, (20 - unseenLeft).clamp(0, 20));
    expect(second.every((q) => q.subject == 'dev'), isTrue);
    for (int i = 0; i < 6; i++) {
      final more = await PscQuestionBankService.getNonRepeatingMcqs(
          category: cat, day: 1 + i, chapter: 4, basePool: const [],
          subject: 'dev');
      await PscQuestionBankService.markQuestionsSeen(cat, more);
      expect(more, hasLength(20));
      expect(more.every((q) => q.subject == 'dev'), isTrue);
    }
  });

  test('mixed sets (OMR mock) interleave many subjects', () async {
    final qs = await PscQuestionBankService.getNonRepeatingMcqs(
        category: '10th Level', day: 3, chapter: 40, basePool: const [],
        count: 40);
    expect(qs, hasLength(40));
    expect(qs.map((q) => q.subject).toSet().length, greaterThan(10));
  });
}
