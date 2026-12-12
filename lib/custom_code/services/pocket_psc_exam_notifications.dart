import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/services/psc_question_bank_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_teaching_notification_data.dart';

/// 🎯 Local notifications for PSC learners built from the exam they selected
/// (e.g. LDC, LGS, Degree Level): a real question from that exam's offline bank,
/// with the answer revealed in the expanded notification text.
class PocketPscExamNotifications {
  PocketPscExamNotifications._();

  static const _letters = ['A', 'B', 'C', 'D'];

  static String _clip(String s, int max) {
    final t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
    return t.length <= max ? t : '${t.substring(0, max - 1)}…';
  }

  /// Returns [count] cards for [day] from the selected exam's question bank.
  /// Empty list when the bank can't be loaded (caller falls back to defaults).
  /// Same day => same cards, different day => different cards (no repeats within a day).
  static Future<List<TeachingNotificationCard>> buildCards({
    required int day,
    required int count,
  }) async {
    final exam = PocketPscExamCatalog.currentExam;
    try {
      final pool = <dynamic>[
        ...await PscQuestionBankService.loadAssetBucket(exam.category),
        ...await PscQuestionBankService.loadAssetBucket('Common'),
      ];
      final qs = pool
          .where((q) =>
              q.options.length >= 2 &&
              (q.questionMl.trim().isNotEmpty ||
                  q.questionEn.trim().isNotEmpty))
          .toList();
      if (qs.isEmpty) return const [];

      final preferEnglish = PocketLanguageService.isEnglish;
      final out = <TeachingNotificationCard>[];
      final start = ((day - 1) * count * 7) % qs.length;
      for (var i = 0; i < count; i++) {
        final q = qs[(start + i * 3) % qs.length];
        final primary = preferEnglish
            ? (q.questionEn.trim().isNotEmpty ? q.questionEn : q.questionMl)
            : (q.questionMl.trim().isNotEmpty ? q.questionMl : q.questionEn);
        final opts = <String>[];
        for (var k = 0; k < q.options.length && k < 4; k++) {
          opts.add('${_letters[k]}) ${_clip(q.options[k].toString(), 40)}');
        }
        final ci = (q.correctIndex as int).clamp(0, q.options.length - 1).toInt();
        final answer =
            '${_letters[ci]}) ${_clip(q.options[ci].toString(), 60)}';
        final why = _clip(q.explanationMl.toString(), 110);
        final body = StringBuffer()
          ..writeln(_clip(primary, 170))
          ..writeln(opts.join('   '))
          ..writeln()
          ..write('✅ Answer: $answer');
        if (why.isNotEmpty) body.write('\n💡 $why');
        out.add(TeachingNotificationCard(
          title: '🎯 ${exam.title} • Quick Question ${i + 1}',
          body: body.toString(),
        ));
      }
      return out;
    } catch (_) {
      return const [];
    }
  }
}
