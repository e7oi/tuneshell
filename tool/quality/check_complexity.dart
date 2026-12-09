// Usage: dart run tool/quality/check_complexity.dart <metrics.json>
//   <exceptions file> <limit>
import 'dart:io';

import 'complexity_gate.dart';

void main(List<String> args) {
  if (args.length != 3) {
    stderr.writeln(
      'usage: check_complexity.dart <metrics.json> <exceptions> <limit>',
    );
    exit(64);
  }
  final limit = int.parse(args[2]);
  final records = recordsFromMetricsJson(File(args[0]).readAsStringSync())
      .where((r) => isLogicFile(r.path, File(r.path).readAsStringSync()));
  final result = checkComplexity(
    records,
    limit: limit,
    exceptions: parseExceptions(File(args[1]).readAsStringSync()),
  );
  result.violations.forEach(stderr.writeln);
  for (final e in result.staleExceptions) {
    stderr.writeln('$e: no longer above $limit, remove it from ${args[1]}');
  }
  if (!result.passed) exit(1);
  stdout.writeln('cyclomatic complexity: no logic function above $limit');
}
