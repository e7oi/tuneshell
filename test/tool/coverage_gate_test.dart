import 'package:flutter_test/flutter_test.dart';

import '../../tool/quality/coverage_gate.dart';

void main() {
  const lcov = '''
SF:lib/domain/a.dart
DA:1,1
DA:2,0
LF:2
LH:1
end_of_record
SF:lib/domain/sub/b.dart
DA:1,1
DA:2,1
LF:2
LH:2
end_of_record
SF:lib/data/c.dart
DA:1,0
LF:1
LH:0
end_of_record
''';

  group('parseLcov', () {
    test('reads the found and hit lines of each file', () {
      final files = parseLcov(lcov);
      expect(files.keys, [
        'lib/domain/a.dart',
        'lib/domain/sub/b.dart',
        'lib/data/c.dart',
      ]);
      expect(files['lib/domain/a.dart'], (found: 2, hit: 1));
    });

    test('normalises absolute and Windows paths to lib/ paths', () {
      final files = parseLcov(
        'SF:/work/tuneshell/lib/domain/a.dart\nLF:4\nLH:4\nend_of_record\n'
        r'SF:C:\work\lib\domain\b.dart'
        '\nLF:2\nLH:1\nend_of_record\n',
      );
      expect(files.keys, ['lib/domain/a.dart', 'lib/domain/b.dart']);
    });
  });

  group('checkCoverage', () {
    test('passes when the folder reaches the threshold', () {
      final result = checkCoverage(parseLcov(lcov), 'lib/domain/', 75);
      expect(result.percent, 75);
      expect(result.passed, isTrue);
    });

    test('fails below the threshold and cites both numbers', () {
      final result = checkCoverage(parseLcov(lcov), 'lib/domain/', 76);
      expect(result.passed, isFalse);
      expect(result.message, contains('75.0 %'));
      expect(result.message, contains('76 %'));
    });

    test('never rounds a coverage below the threshold up to it', () {
      final result = checkCoverage(
        {'lib/domain/a.dart': (found: 10000, hit: 9396)},
        'lib/domain/',
        94,
      );
      expect(result.passed, isFalse);
      expect(result.message, contains('93.9 %'));
    });

    test('ignores files outside the folder', () {
      final result = checkCoverage(parseLcov(lcov), 'lib/data/', 0);
      expect(result.found, 1);
      expect(result.hit, 0);
    });

    test('fails when no file of the folder was measured', () {
      final result = checkCoverage(parseLcov(lcov), 'lib/ui/', 0);
      expect(result.passed, isFalse);
      expect(result.message, contains('no measured line'));
    });
  });
}
