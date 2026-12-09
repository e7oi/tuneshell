import 'package:flutter_test/flutter_test.dart';

import '../../tool/quality/complexity_gate.dart';

void main() {
  group('isLogicFile', () {
    test('every file of lib/domain/ is logic', () {
      expect(isLogicFile('lib/domain/x.dart', ''), isTrue);
    });

    test(
      'a file of lib/features/ is logic without a Flutter widget import',
      () {
        expect(
          isLogicFile(
            'lib/features/home/home_providers.dart',
            "import 'package:flutter_riverpod/flutter_riverpod.dart';",
          ),
          isTrue,
        );
      },
    );

    test(
      'a file of lib/features/ that imports Flutter widgets is interface',
      () {
        for (final lib in ['material', 'widgets', 'cupertino']) {
          expect(
            isLogicFile(
              'lib/features/player/player_page.dart',
              "import 'package:flutter/$lib.dart';",
            ),
            isFalse,
            reason: lib,
          );
        }
      },
    );

    test('other folders are out of scope', () {
      expect(isLogicFile('lib/data/db/x.dart', ''), isFalse);
      expect(isLogicFile('lib/ui/widgets/x.dart', ''), isFalse);
    });
  });

  group('parseExceptions', () {
    test('reads one function per line and skips comments and blanks', () {
      final exceptions = parseExceptions('''
# Reason: inherited, MPL-084.
lib/domain/a.dart A.run

lib/domain/b.dart  B.go  # trailing comment
''');
      expect(exceptions, {'lib/domain/a.dart A.run', 'lib/domain/b.dart B.go'});
    });
  });

  group('checkComplexity', () {
    const records = [
      (path: 'lib/domain/a.dart', function: 'A.simple', complexity: 10),
      (path: 'lib/domain/a.dart', function: 'A.tangled', complexity: 11),
      (path: 'lib/domain/a.dart', function: 'A.==', complexity: 14),
      (path: 'lib/domain/a.dart', function: 'A.copyWith', complexity: 12),
      (path: 'lib/domain/b.dart', function: 'B.listed', complexity: 15),
    ];

    test('a function at the limit passes, one above fails', () {
      final result = checkComplexity(
        records,
        limit: 10,
        exceptions: {'lib/domain/b.dart B.listed'},
      );
      expect(result.violations, [
        'lib/domain/a.dart A.tangled: complexity 11 > 10',
      ]);
      expect(result.passed, isFalse);
    });

    test('equality operators and copyWith are structural, not checked', () {
      final result = checkComplexity(
        records.where((r) => r.function != 'A.tangled'),
        limit: 10,
        exceptions: {'lib/domain/b.dart B.listed'},
      );
      expect(result.passed, isTrue);
    });

    test('an exception that no longer exceeds the limit must be removed', () {
      final result = checkComplexity(
        [(path: 'lib/domain/b.dart', function: 'B.listed', complexity: 9)],
        limit: 10,
        exceptions: {'lib/domain/b.dart B.listed', 'lib/domain/c.dart C.gone'},
      );
      expect(result.passed, isFalse);
      expect(result.staleExceptions, [
        'lib/domain/b.dart B.listed',
        'lib/domain/c.dart C.gone',
      ]);
    });
  });

  group('recordsFromMetricsJson', () {
    test('keeps the cyclomatic complexity of each function', () {
      const json = '''
{"records":[{"path":"lib/domain/a.dart","functions":{"A.run":{"metrics":[
{"metricsId":"lines-of-code","value":30},
{"metricsId":"cyclomatic-complexity","value":4}]}}}]}
''';
      expect(recordsFromMetricsJson(json), [
        (path: 'lib/domain/a.dart', function: 'A.run', complexity: 4),
      ]);
    });
  });
}
