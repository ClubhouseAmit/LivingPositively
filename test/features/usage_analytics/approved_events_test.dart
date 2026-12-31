import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/usage_analytics/data/approved_events.dart';

/// Functions that hand their event name and properties on to `trackEvent`.
const Set<String> _senders = <String>{
  'trackEvent',
  '_trackEventSafely',
  '_trackUsage',
};

/// The one call in each of those functions that passes on what it was given.
/// Any other call has to name its event, so a new wrapper can't hide one.
const Map<String, String> _forwarded = <String, String>{
  'image_picker_repository.dart': 'eventName, properties',
  'usage_tracker.dart': 'event, properties',
};

/// Property maps built elsewhere, with the names they can add.
const Map<String, Set<String>> _spreads = <String, Set<String>>{
  // GoogleSignInAttemptTelemetry.record. auth_telemetry_test.dart checks it.
  'details': <String>{'stage', 'duration_ms', 'error_code'},
};

final RegExp _text = RegExp(r'''(['"])((?:(?!\1).)*)\1''');

/// Every call to one of [_senders] in the app, as file and arguments.
Iterable<(String, String)> _calls() sync* {
  final Iterable<File> files = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((File file) => file.path.endsWith('.dart'));
  for (final File file in files) {
    final String source = file.readAsStringSync();
    for (final RegExpMatch call in RegExp(
      r'(?<!void>? )\b(\w+)\(',
    ).allMatches(source)) {
      if (!_senders.contains(call[1])) continue;
      int depth = 1;
      int end = call.end;
      while (depth > 0) {
        depth += switch (source[end++]) {
          '(' => 1,
          ')' => -1,
          _ => 0,
        };
      }
      yield (
        file.path,
        source
            .substring(call.end, end - 1)
            .replaceAll(RegExp(r'\s+'), ' ')
            .replaceAll(RegExp(r',?\s*$'), '')
            .trim(),
      );
    }
  }
}

void main() {
  test('every event and property the app sends is on the approved list', () {
    final Set<String> sent = <String>{};
    final Set<String> forwarding = <String>{};
    for (final (String file, String arguments) in _calls()) {
      final String fileName = file.split(RegExp(r'[/\\]')).last;
      if (_forwarded[fileName] == arguments) {
        expect(
          forwarding.add(fileName),
          isTrue,
          reason: '$file forwards twice',
        );
        continue;
      }
      final String reason = '$file: trackEvent($arguments)';
      final RegExpMatch? name = _text.matchAsPrefix(arguments) as RegExpMatch?;
      expect(name, isNotNull, reason: '$reason needs a literal event name');
      final String event = name![2]!;
      expect(approvedAnalyticsEvents, contains(event), reason: reason);
      sent.add(event);

      final String rest = arguments.substring(name.end).trim();
      if (rest.isEmpty) continue;
      expect(rest, matches(r'^, \{.*\}$'), reason: '$reason needs a map');
      final Set<String> properties = <String>{
        for (final RegExpMatch key in RegExp(
          '${_text.pattern}\\s*:',
        ).allMatches(rest))
          key[2]!,
        for (final RegExpMatch spread in RegExp(
          r'\.\.\.\??(\w+)',
        ).allMatches(rest))
          ...?_spreads[spread[1]],
      };
      // Each entry is a literal key or a known spread, so none was missed.
      expect(
        rest.substring(3, rest.length - 1).split(',').where((String part) {
          return part.trim().isNotEmpty;
        }),
        everyElement(
          anyOf(
            matches('^\\s*${_text.pattern}\\s*:'),
            predicate(
              (String part) => _spreads.containsKey(
                part.trim().replaceFirst('...', ''),
              ),
            ),
          ),
        ),
        reason: '$reason has a property the test can not read',
      );
      expect(
        approvedAnalyticsEvents[event],
        containsAll(properties),
        reason: reason,
      );
    }
    // An entry nobody sends would let a forgotten property through.
    expect(sent, approvedAnalyticsEvents.keys.toSet());
  });

  test('nothing links an install to a person', () {
    final RegExp linking = RegExp(
      r'\.(identify|alias|getPeople|registerSuperProperties\w*|setGroup|'
      r'addGroup|trackWithGroups)\(',
    );
    for (final FileSystemEntity file in Directory(
      'lib',
    ).listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      final String source = file.readAsStringSync();
      if (!source.contains('mixpanel')) continue;
      expect(source, isNot(contains(linking)), reason: file.path);
    }
  });
}
