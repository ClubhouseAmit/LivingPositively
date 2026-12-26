import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'coverage gate accepts reports for the active integration targets',
    () async {
      final result = await _runGate([
        _lcov('lib/main.dart', hitLines: 1, totalLines: 1),
        _lcov(
          'lib/features/wellness_tools/ui/player.dart',
          hitLines: 1,
          totalLines: 1,
        ),
        _lcov(
          'lib/util/async/logger_service.dart',
          hitLines: 1,
          totalLines: 1,
        ),
      ]);

      expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
    },
  );

  test('coverage gate rejects every configured file below its floor', () async {
    final result = await _runGate([
      _lcov('lib/main.dart', hitLines: 1, totalLines: 2),
      _lcov(
        'lib/features/wellness_tools/ui/player.dart',
        hitLines: 1,
        totalLines: 2,
      ),
      _lcov(
        'lib/util/async/logger_service.dart',
        hitLines: 1,
        totalLines: 2,
      ),
    ]);

    expect(result.exitCode, 1, reason: '${result.stdout}\n${result.stderr}');
    expect(result.stderr, contains('lib/main.dart'));
    expect(
      result.stderr,
      contains('lib/features/wellness_tools/ui/player.dart'),
    );
    expect(result.stderr, contains('lib/util/async/logger_service.dart'));
  });

  test('coverage gate rejects a missing configured file', () async {
    final result = await _runGate([
      _lcov('lib/main.dart', hitLines: 1, totalLines: 1),
      _lcov(
        'lib/features/wellness_tools/ui/player.dart',
        hitLines: 1,
        totalLines: 1,
      ),
    ]);

    expect(result.exitCode, 1, reason: '${result.stdout}\n${result.stderr}');
    expect(result.stderr, contains('lib/util/async/logger_service.dart'));
  });
}

Future<ProcessResult> _runGate(List<String> records) async {
  final tempDirectory = await Directory.systemTemp.createTemp(
    'mazilon-integration-coverage-',
  );
  addTearDown(() => tempDirectory.delete(recursive: true));

  final coverageDirectory = Directory(
    '${tempDirectory.path}${Platform.pathSeparator}coverage',
  )..createSync();
  File(
    '${coverageDirectory.path}${Platform.pathSeparator}integration.info',
  ).writeAsStringSync(records.join());

  // Keep both Dart sources in the fixture so the subprocess cannot pick up
  // native asset metadata from other tests running in the Flutter project.
  const scriptName = 'check_integration_coverage.dart';
  for (final name in [scriptName, '_lcov_parser.dart']) {
    await File('scripts/$name').copy('${tempDirectory.path}/$name');
  }
  final flutterRoot = Platform.environment['FLUTTER_ROOT']!;
  final dartExecutable =
      '$flutterRoot${Platform.pathSeparator}bin${Platform.pathSeparator}cache'
      '${Platform.pathSeparator}dart-sdk${Platform.pathSeparator}bin'
      '${Platform.pathSeparator}dart${Platform.isWindows ? '.exe' : ''}';
  return Process.run(dartExecutable, [
    scriptName,
  ], workingDirectory: tempDirectory.path);
}

String _lcov(String path, {required int hitLines, required int totalLines}) {
  final lines = List.generate(
    totalLines,
    (index) => 'DA:${index + 1},${index < hitLines ? 1 : 0}\n',
  ).join();
  return 'SF:$path\n'
      '$lines'
      'LF:$totalLines\n'
      'LH:$hitLines\n'
      'end_of_record\n';
}
