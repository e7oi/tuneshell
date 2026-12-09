/// Cyclomatic complexity limit of the quality gate (MPL-084, ADR-027), as
/// pure functions so that the gate itself is tested.
library;

import 'dart:convert';

/// Complexity of one function, as reported by `dart_code_linter`.
typedef FunctionComplexity = ({String path, String function, int complexity});

final _widgetImport = RegExp(
  r'''import\s+['"]package:flutter/(material|widgets|cupertino)\.dart['"]''',
);

/// Whether [path] holds logic checked by the limit: all of `lib/domain/`, and
/// the files of `lib/features/` that build no widget (notifiers, models).
/// Interface code is left to widget tests and review (ADR-027).
bool isLogicFile(String path, String source) {
  if (path.startsWith('lib/domain/')) return true;
  if (!path.startsWith('lib/features/')) return false;
  return !_widgetImport.hasMatch(source);
}

/// Reads the exception list: one `<path> <function>` per line, `#` comments.
Set<String> parseExceptions(String text) => {
  for (final raw in text.split('\n'))
    if (raw.split('#').first.trim() case final line when line.isNotEmpty)
      line.split(RegExp(r'\s+')).join(' '),
};

/// Reads the JSON report of `dart_code_linter:metrics analyze`.
List<FunctionComplexity> recordsFromMetricsJson(String json) {
  final report = jsonDecode(json) as Map<String, dynamic>;
  return [
    for (final record in report['records'] as List<dynamic>)
      ..._functionsOf(record as Map<String, dynamic>),
  ];
}

Iterable<FunctionComplexity> _functionsOf(Map<String, dynamic> record) sync* {
  final path = record['path'] as String;
  final functions = record['functions'] as Map<String, dynamic>? ?? const {};
  for (final MapEntry(:key, :value) in functions.entries) {
    final metrics = (value as Map<String, dynamic>)['metrics'] as List<dynamic>;
    for (final metric in metrics.cast<Map<String, dynamic>>()) {
      if (metric['metricsId'] == 'cyclomatic-complexity') {
        yield (
          path: path,
          function: key,
          complexity: (metric['value'] as num).toInt(),
        );
      }
    }
  }
}

/// Outcome of [checkComplexity].
typedef ComplexityResult = ({
  List<String> violations,
  List<String> staleExceptions,
  bool passed,
});

/// Checks every function against [limit], except the listed [exceptions].
///
/// An exception that is no longer above the limit, or no longer exists, is
/// reported so that the list only shrinks.
ComplexityResult checkComplexity(
  Iterable<FunctionComplexity> records, {
  required int limit,
  required Set<String> exceptions,
}) {
  final violations = <String>[];
  final stillNeeded = <String>{};
  for (final r in records) {
    // One `&&` or `??` per field: size, not decisions (ADR-027).
    if (r.function.endsWith('.==') || r.function.endsWith('.copyWith')) {
      continue;
    }
    if (r.complexity <= limit) continue;
    final key = '${r.path} ${r.function}';
    if (exceptions.contains(key)) {
      stillNeeded.add(key);
    } else {
      violations.add('$key: complexity ${r.complexity} > $limit');
    }
  }
  final stale = [
    for (final e in exceptions)
      if (!stillNeeded.contains(e)) e,
  ]..sort();
  return (
    violations: violations,
    staleExceptions: stale,
    passed: violations.isEmpty && stale.isEmpty,
  );
}
