/// Coverage threshold of the quality gate (MPL-084, ADR-027), as pure
/// functions so that the gate itself is tested.
library;

/// Lines found and hit for one source file.
typedef LineCount = ({int found, int hit});

/// Reads an `lcov.info` report into line counts keyed by a `lib/` path.
Map<String, LineCount> parseLcov(String lcov) {
  final files = <String, LineCount>{};
  String? file;
  var found = 0;
  var hit = 0;
  for (final raw in lcov.split('\n')) {
    final line = raw.trim();
    if (line.startsWith('SF:')) {
      file = _libPath(line.substring(3));
      found = 0;
      hit = 0;
    } else if (line.startsWith('LF:')) {
      found = int.parse(line.substring(3));
    } else if (line.startsWith('LH:')) {
      hit = int.parse(line.substring(3));
    } else if (line == 'end_of_record' && file != null) {
      files[file] = (found: found, hit: hit);
      file = null;
    }
  }
  return files;
}

// flutter test writes relative paths, other tools absolute ones.
String _libPath(String path) {
  final slashed = path.replaceAll(r'\', '/');
  if (slashed.startsWith('lib/')) return slashed;
  final index = slashed.lastIndexOf('/lib/');
  return index < 0 ? slashed : slashed.substring(index + 1);
}

/// Outcome of [checkCoverage].
typedef CoverageResult = ({
  int found,
  int hit,
  double percent,
  bool passed,
  String message,
});

/// Checks that the line coverage of [folder] reaches [threshold] percent.
CoverageResult checkCoverage(
  Map<String, LineCount> files,
  String folder,
  int threshold,
) {
  var found = 0;
  var hit = 0;
  for (final MapEntry(:key, :value) in files.entries) {
    if (!key.startsWith(folder)) continue;
    found += value.found;
    hit += value.hit;
  }
  if (found == 0) {
    return (
      found: 0,
      hit: 0,
      percent: 0,
      passed: false,
      message:
          '$folder: no measured line, was flutter test run with '
          '--coverage?',
    );
  }
  final percent = 100 * hit / found;
  final passed = percent >= threshold;
  final verdict = passed ? 'reaches' : 'is below';
  return (
    found: found,
    hit: hit,
    percent: percent,
    passed: passed,
    message:
        '$folder: line coverage ${_floor1(percent)} % '
        '($hit/$found) $verdict the threshold of $threshold %',
  );
}

// Rounded down so that a failing coverage never prints as the threshold.
String _floor1(double percent) =>
    ((percent * 10).floor() / 10).toStringAsFixed(1);
