import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../scripts/_analytics_export.dart';

const Map<String, String> _credentials = {
  'MIXPANEL_SERVICE_ACCOUNT_USERNAME': 'synthetic-user',
  'MIXPANEL_SERVICE_ACCOUNT_SECRET': 'synthetic-secret',
  'MIXPANEL_PROJECT_ID': '123',
};

int _id = 0;

/// One line of Mixpanel's raw export.
String _line(
  String event,
  String utc, {
  Map<String, Object?> properties = const {},
  String? insertId,
  Duration delay = const Duration(seconds: 5),
}) {
  final time = DateTime.parse('${utc}Z');
  return jsonEncode({
    'event': event,
    'properties': {
      'time': time.millisecondsSinceEpoch ~/ 1000,
      'distinct_id': r'$device:a1',
      r'$insert_id': insertId ?? 'id-${_id++}',
      r'$os': 'Android',
      r'$app_version_string': '1.7.1',
      'mp_country_code': 'IL',
      'mp_processing_time_ms': time.add(delay).millisecondsSinceEpoch,
      ...properties,
    },
  });
}

void main() {
  late HttpServer server;
  late Directory folder;
  late Future<void> Function(HttpRequest request) answer;
  late List<HttpRequest> requests;
  late Uri address;
  late StringBuffer out;
  late StringBuffer err;

  setUp(() async {
    folder = Directory.systemTemp.createTempSync('export_analytics_test_');
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    address = Uri.parse('http://${server.address.host}:${server.port}');
    requests = [];
    server.listen((request) async {
      requests.add(request);
      await answer(request);
    });
    out = StringBuffer();
    err = StringBuffer();
  });

  tearDown(() async {
    await server.close(force: true);
    folder.deleteSync(recursive: true);
  });

  void answerWith(List<String> lines) => answer = (request) async {
    request.response.add(utf8.encode(lines.join('\n')));
    await request.response.close();
  };

  Future<int> export(
    String start,
    String end, {
    Map<String, String> environment = _credentials,
  }) => runAnalyticsExport(
    arguments: [start, end, folder.path],
    environment: environment,
    out: out,
    err: err,
    server: address,
    now: DateTime.utc(2027, 1, 20),
  );

  List<String> files() => [
    for (final file in folder.listSync()) file.uri.pathSegments.last,
  ]..sort();

  List<String> rows(String file) =>
      File('${folder.path}/$file').readAsStringSync().trim().split('\r\n');

  /// The value of [column] in [row] of [file].
  String cell(String file, int row, String column) {
    final header = rows(file).first.split(',');
    return rows(file)[row].split(',')[header.indexOf(column)];
  }

  test('one month has both its first and last day, and nothing else', () async {
    answerWith([
      _line('Session started', '2026-11-30 23:59:59'),
      _line('Session started', '2026-12-01 00:00:00'),
      _line('Session started', '2026-12-31 23:59:59'),
      _line('Session started', '2027-01-01 00:00:00'),
    ]);
    expect(await export('2026-12-01', '2026-12-31'), 0, reason: '$err');
    const file = 'usage_2026-12-01_2026-12-31.csv';
    expect(files(), [file]);
    expect(rows(file), hasLength(3));
    expect(rows(file)[1], startsWith('2026-12-01 00:00:00,Session started,'));
    expect(rows(file)[2], startsWith('2026-12-31 23:59:59,Session started,'));

    // Asks for a day more on each side, for projects in another timezone.
    expect(requests.single.uri.queryParameters, {
      'project_id': '123',
      'from_date': '2026-11-30',
      'to_date': '2027-01-01',
    });
    expect(
      requests.single.headers.value(HttpHeaders.authorizationHeader),
      'Basic ${base64Encode(utf8.encode('synthetic-user:synthetic-secret'))}',
    );
  });

  test('a range over three months has each event once', () async {
    final repeated = _line(
      'Page opened',
      '2026-12-05 10:00:00',
      insertId: 'same',
    );
    answerWith([
      _line('Page opened', '2026-11-14 10:00:00'),
      _line('Page opened', '2026-11-15 10:00:00'),
      repeated,
      repeated,
      _line('Page opened', '2027-01-10 10:00:00'),
      _line('Page opened', '2027-01-11 10:00:00'),
    ]);
    expect(await export('2026-11-15', '2027-01-10'), 0, reason: '$err');
    expect(files(), [
      'usage_2026-11-15_2026-11-30.csv',
      'usage_2026-12-01_2026-12-31.csv',
      'usage_2027-01-01_2027-01-10.csv',
    ]);
    for (final file in files()) {
      expect(rows(file), hasLength(2), reason: file);
    }
  });

  test('Excel can read Hebrew, and runs no formulas', () async {
    answerWith([
      _line(
        'Video paused',
        '2026-12-05 10:00:00',
        properties: {'title': 'נשימה, "רגועה"', 'url': '=HYPERLINK("x")'},
      ),
    ]);
    expect(await export('2026-12-01', '2026-12-31'), 0, reason: '$err');
    final file = File('${folder.path}/${files().single}');
    expect(file.readAsBytesSync().take(3), [0xEF, 0xBB, 0xBF]);
    expect(file.readAsStringSync(), contains('"נשימה, ""רגועה"""'));
    expect(file.readAsStringSync(), contains('"\'=HYPERLINK(""x"")"'));
  });

  test('leaves out what is not approved and lists the names', () async {
    answerWith([
      _line(
        'Page closed',
        '2026-12-05 10:00:00',
        properties: {
          'page': 'sos',
          'duration_seconds': 20,
          r'$city': 'Synthetic City',
          r'$region': 'Synthetic Region',
          r'$model': 'Synthetic Phone',
          'mystery': 'Synthetic Secret',
          // Approved, but for another event.
          'title': 'Synthetic Title',
        },
      ),
      _line('Old event', '2026-12-06 10:00:00', properties: {'page': 'Hidden'}),
    ]);
    expect(await export('2026-12-01', '2026-12-31'), 0, reason: '$err');
    final file = files().single;
    final text = File('${folder.path}/$file').readAsStringSync();
    expect(text, isNot(contains('Synthetic')));
    expect(text, isNot(contains('Hidden')));
    expect(cell(file, 1, 'property: page'), 'sos');
    expect(cell(file, 1, 'property: duration_seconds'), '20');
    expect(cell(file, 1, 'install_id'), r'$device:a1');
    expect(cell(file, 1, 'platform'), 'Android');
    expect(cell(file, 1, 'app_version'), '1.7.1');
    expect(cell(file, 1, 'country'), 'IL');
    expect('$out', contains('without details: Old event'));
    expect(
      '$out',
      contains(
        r'Properties left out: $city, $insert_id, $model, $region, '
        'mp_processing_time_ms, mystery, page, title',
      ),
    );
    expect('$out', isNot(contains('Synthetic')));
  });

  test('warns when the times are not in UTC', () async {
    List<String> events(Duration delay) => [
      for (var i = 0; i < 30; i++)
        _line('Page opened', '2026-12-05 10:00:00', delay: delay),
    ];
    answerWith(events(const Duration(minutes: 1)));
    expect(await export('2026-12-01', '2026-12-31'), 0);
    expect('$out', isNot(contains('do not look like UTC')));
    answerWith(events(const Duration(hours: -2)));
    expect(await export('2026-12-01', '2026-12-31'), 0);
    expect('$out', contains('do not look like UTC'));
  });

  group('leaves no file and explains', () {
    Future<void> expectFailure(String message) async {
      expect(await export('2026-12-01', '2026-12-31'), 1);
      expect('$err', contains(message));
      expect(files(), isEmpty);
      expect('$out$err', isNot(contains('synthetic-')));
    }

    for (final (int status, String message) in [
      (401, 'rejected the credentials'),
      (403, 'rejected the credentials'),
      (400, 'Check the dates'),
      (429, 'Wait an hour'),
      (503, 'status 503'),
    ]) {
      test('status $status', () async {
        answer = (request) async {
          request.response
            ..statusCode = status
            ..write('synthetic-secret echoed by the server');
          await request.response.close();
        };
        await expectFailure(message);
      });
    }

    test('an answer that ends with an error text', () async {
      answerWith([
        _line('Page opened', '2026-12-05 10:00:00'),
        'terminated early',
      ]);
      await expectFailure('may be incomplete');
    });

    test('a connection that is cut off', () async {
      answer = (request) async {
        final socket = await request.response.detachSocket(writeHeaders: false);
        final line = _line('Page opened', '2026-12-05 10:00:00');
        socket.write('HTTP/1.1 200 OK\r\nContent-Length: 9999\r\n\r\n$line\n');
        await socket.flush();
        socket.destroy();
      };
      await expectFailure('cut off');
    });

    test('no connection', () async {
      await server.close(force: true);
      await expectFailure('the connection to Mixpanel failed');
    });
  });

  test('checks the input before it connects', () async {
    for (final name in _credentials.keys) {
      expect(
        await export(
          '2026-12-01',
          '2026-12-31',
          environment: {..._credentials, name: ' '},
        ),
        1,
      );
      expect('$err', contains('$name must be set'));
    }
    for (final (String start, String end, String message) in [
      ('2026-12-31', '2026-12-01', 'before the start'),
      ('2026-02-30', '2026-12-01', 'not a date'),
      ('1/12/2026', '2026-12-01', 'not a date'),
      ('2027-01-01', '2027-01-21', 'in the future'),
    ]) {
      expect(await export(start, end), 1);
      expect('$err', contains(message));
    }
    expect(
      await export(
        '2026-12-01',
        '2026-12-31',
        environment: {..._credentials, 'MIXPANEL_REGION': 'mars'},
      ),
      1,
    );
    expect('$err', contains('must be us, eu or in'));
    expect(requests, isEmpty);
    expect(files(), isEmpty);
  });
}
