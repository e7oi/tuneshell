// Usage: dart run tool/quality/check_coverage.dart <lcov.info> <folder> <min %>
import 'dart:io';

import 'coverage_gate.dart';

void main(List<String> args) {
  if (args.length != 3) {
    stderr.writeln('usage: check_coverage.dart <lcov.info> <folder> <min %>');
    exit(64);
  }
  final result = checkCoverage(
    parseLcov(File(args[0]).readAsStringSync()),
    args[1],
    int.parse(args[2]),
  );
  (result.passed ? stdout : stderr).writeln(result.message);
  if (!result.passed) exit(1);
}
