// Kerala PSC question-bank compiler.
//
// Compiles the human-editable sources in `tool/psc_bank/data/<bucket>[.part].txt`
// into the compact gzip assets the app loads lazily at runtime:
// `assets/curriculum/psc_<bucket>.json.gz`.
//
// Run from the project root:   dart run tool/psc_bank/build_psc_bank.dart
//
// ── Source format ────────────────────────────────────────────────────────────
//   # comment
//   @s <subject>          set the subject key for the following questions
//                         (also clears the topic tag)
//   @t <tag>              set the fine-grained topic tag (optional)
//   EN question | ML question | CORRECT | wrong 1 | wrong 2 | wrong 3 [| explanation]
//
//   The correct answer is ALWAYS written first; the compiler places it at a
//   deterministic pseudo-random position so answers are balanced across A–D.
//   An empty ML field falls back to the English text.
//
//   Fact tables generate several questions from one compact list of rows:
//   @table
//   @q EN template | ML template | answerColumn [| explanation template]
//   value0 | value1 | value2 ...
//   @end
//   Templates use {0}, {1}, … for row columns and {a} for the answer.
//   Distractors are drawn from the other rows' values of the answer column,
//   plus any extra values listed on an "@pool v1 | v2 | …" line in the table.
//
// ── Output item (JSON) ───────────────────────────────────────────────────────
//   {"s": subject, "t": tag?, "ml", "en", "o": [4 options], "a": index, "e"}
import 'dart:convert';
import 'dart:io';

const _dataDir = 'tool/psc_bank/data';
const _outDir = 'assets/curriculum';

/// Subject keys understood by the app (kept in sync with `PscSubjects` in
/// lib/custom_code/widgets/psc_90day/psc_study_plan.dart).
const knownSubjects = {
  'ml', 'en', 'math', 'reason', 'kh', 'ren', 'inh', 'pol', 'kgeo', 'igeo', //
  'eco', 'phy', 'chem', 'bio', 'it', 'sci', 'env', 'gk', 'forces', 'law',
  'ped', 'bank', 'acc', 'dev', 'arts', 'mv', 'auto', 'rail',
};

class _Item {
  final String s, t, ml, en, e;
  final String correct;
  final List<String> wrong;
  final String where;
  _Item(this.s, this.t, this.ml, this.en, this.correct, this.wrong, this.e,
      this.where);
}

int _fnv(String s) {
  var h = 0x811c9dc5;
  for (final c in s.codeUnits) {
    h ^= c;
    h = (h * 0x01000193) & 0xffffffff;
  }
  return h;
}

List<String> _split(String line) =>
    line.split('|').map((e) => e.trim()).toList();

String _fill(String tpl, List<String> row, String answer) {
  var out = tpl.replaceAll('{a}', answer);
  for (var i = 0; i < row.length; i++) {
    out = out.replaceAll('{$i}', row[i]);
  }
  return out;
}

List<_Item> _parse(File f, List<String> errors) {
  final items = <_Item>[];
  final name = f.uri.pathSegments.last;
  var subject = '';
  var tag = '';
  List<List<String>>? tplRows; // templates for current table
  List<(List<String>, int)>? rows;
  var extraPool = <String>[];
  var tableStart = 0;

  void flushTable() {
    final tpls = tplRows!;
    final data = rows!;
    for (final tpl in tpls) {
      final col = int.tryParse(tpl[2]) ?? -1;
      final distinct = <String>{
        for (final r in data)
          if (col >= 0 && col < r.$1.length) r.$1[col],
        ...extraPool,
      };
      for (final (row, line) in data) {
        final where = '$name:$line';
        if (col < 0 || col >= row.length) {
          errors.add('$where answer column $col out of range');
          continue;
        }
        final ans = row[col];
        final pool = distinct.where((v) => v != ans).toList()
          ..sort((a, b) => _fnv('$a#${row[0]}').compareTo(_fnv('$b#${row[0]}')));
        if (pool.length < 3) {
          errors.add('$where table (from line $tableStart) needs ≥4 distinct '
              'values in column $col');
          continue;
        }
        items.add(_Item(
          subject,
          tag,
          _fill(tpl[1], row, ans),
          _fill(tpl[0], row, ans),
          ans,
          pool.take(3).toList(),
          tpl.length > 3 ? _fill(tpl[3], row, ans) : '',
          where,
        ));
      }
    }
    tplRows = null;
    rows = null;
    extraPool = [];
  }

  final lines = f.readAsLinesSync();
  for (var i = 0; i < lines.length; i++) {
    final raw = lines[i].trim();
    final ln = i + 1;
    if (raw.isEmpty || raw.startsWith('#')) continue;
    if (raw.startsWith('@s ')) {
      subject = raw.substring(3).trim();
      tag = '';
      if (!knownSubjects.contains(subject)) {
        errors.add('$name:$ln unknown subject "$subject"');
      }
      continue;
    }
    if (raw.startsWith('@t ')) {
      tag = raw.substring(3).trim();
      continue;
    }
    if (raw == '@table') {
      tplRows = [];
      rows = [];
      tableStart = ln;
      continue;
    }
    if (raw.startsWith('@q ')) {
      if (tplRows == null) {
        errors.add('$name:$ln @q outside @table');
        continue;
      }
      final t = _split(raw.substring(3));
      if (t.length < 3) errors.add('$name:$ln @q needs EN | ML | column');
      tplRows!.add(t);
      continue;
    }
    if (raw.startsWith('@pool ')) {
      extraPool.addAll(_split(raw.substring(6)));
      continue;
    }
    if (raw == '@end') {
      if (tplRows == null) {
        errors.add('$name:$ln @end without @table');
      } else {
        flushTable();
      }
      continue;
    }
    if (subject.isEmpty) {
      errors.add('$name:$ln question before any @s subject');
      continue;
    }
    final parts = _split(raw);
    if (rows != null) {
      rows!.add((parts, ln));
      continue;
    }
    if (parts.length < 6) {
      errors.add('$name:$ln expected ≥6 "|" fields, got ${parts.length}');
      continue;
    }
    items.add(_Item(subject, tag, parts[1], parts[0], parts[2],
        parts.sublist(3, 6), parts.length > 6 ? parts[6] : '', '$name:$ln'));
  }
  if (tplRows != null) errors.add('$name: unterminated @table at $tableStart');
  return items;
}

Map<String, dynamic> _emit(_Item it) {
  final opts = <String>[...it.wrong];
  final pos = _fnv(it.en) % 4;
  opts.insert(pos, it.correct);
  return {
    's': it.s,
    if (it.t.isNotEmpty) 't': it.t,
    'ml': it.ml.isEmpty ? it.en : it.ml,
    'en': it.en,
    'o': opts,
    'a': pos,
    'e': it.e.isEmpty ? 'ശരിയുത്തരം: ${it.correct}.' : it.e,
  };
}

void main(List<String> args) {
  final dir = Directory(_dataDir);
  if (!dir.existsSync()) {
    stderr.writeln('Run from the project root ($_dataDir not found).');
    exit(2);
  }
  final errors = <String>[];
  final files = dir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.txt'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  // A bucket may span several files: common.txt, common.geo.txt, … → common.
  final built = <String, List<_Item>>{};
  for (final f in files) {
    final bucket = f.uri.pathSegments.last.split('.').first;
    built.putIfAbsent(bucket, () => []).addAll(_parse(f, errors));
  }
  for (final items in built.values) {
    final seen = <String, String>{};
    for (final it in items) {
      final key = it.en.toLowerCase();
      if (seen.containsKey(key)) {
        errors.add('${it.where} duplicate question (first at ${seen[key]})');
      }
      seen[key] = it.where;
      final opts = [it.correct, ...it.wrong];
      if (opts.any((o) => o.isEmpty)) errors.add('${it.where} empty option');
      if (opts.map((o) => o.toLowerCase()).toSet().length != 4) {
        errors.add('${it.where} options must be 4 distinct values');
      }
    }
  }

  if (errors.isNotEmpty) {
    stderr.writeln('✗ ${errors.length} problem(s):');
    for (final e in errors) {
      stderr.writeln('  $e');
    }
    exit(1);
  }

  var total = 0;
  for (final entry in built.entries) {
    final json = jsonEncode(entry.value.map(_emit).toList());
    final gz = GZipCodec(level: 9).encode(utf8.encode(json));
    File('$_outDir/psc_${entry.key}.json.gz').writeAsBytesSync(gz);
    final bySubject = <String, int>{};
    for (final it in entry.value) {
      bySubject[it.s] = (bySubject[it.s] ?? 0) + 1;
    }
    total += entry.value.length;
    stdout.writeln('✓ psc_${entry.key}.json.gz  ${entry.value.length} Qs  '
        '${(gz.length / 1024).toStringAsFixed(1)} KB  $bySubject');
  }
  stdout.writeln('Total: $total questions');
}
