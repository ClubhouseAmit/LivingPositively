import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:mazilon/features/usage_analytics/data/approved_events.dart';

const String _usage =
    'Usage: dart run scripts/export_analytics.dart '
    '<start yyyy-mm-dd> <end yyyy-mm-dd> [folder]';

/// Region to Mixpanel's export server.
const Map<String, String> _servers = <String, String>{
  'us': 'https://data.mixpanel.com',
  'eu': 'https://data-eu.mixpanel.com',
  'in': 'https://data-in.mixpanel.com',
};

const int _excelRowLimit = 1048576;

/// Mixpanel's own properties that get a fixed column.
const Map<String, String> _fixedColumns = <String, String>{
  'distinct_id': 'install_id',
  r'$os': 'platform',
  r'$app_version_string': 'app_version',
  'mp_country_code': 'country',
};

/// A problem the person running the command can act on.
class _ExportFailure implements Exception {
  const _ExportFailure(this.message);
  final String message;
}

/// Runs the export and returns the exit code.
///
/// Files appear under their final names only after all data was received, and
/// messages never contain credentials or what the server answered.
Future<int> runAnalyticsExport({
  required List<String> arguments,
  required Map<String, String> environment,
  required StringSink out,
  required StringSink err,
  Uri? server,
  DateTime? now,
}) async {
  try {
    final request = _Request.parse(arguments, environment, server, now);
    await _export(request, out);
    return 0;
  } on _ExportFailure catch (failure) {
    err.writeln('Export failed: ${failure.message}');
  } on TimeoutException {
    err.writeln('Export failed: Mixpanel stopped answering. Try again later.');
  } on FileSystemException catch (error) {
    err.writeln(
      'Export failed: could not write "${error.path}". '
      'Check the free space, close the file if it is open in Excel, and run '
      'the whole export again.',
    );
    return 1;
  } on IOException {
    err.writeln(
      'Export failed: the connection to Mixpanel failed or was cut off. '
      'Check the network and try again.',
    );
  }
  err.writeln('Nothing was exported.');
  return 1;
}

class _Request {
  _Request._(this.start, this.end, this.folder, this.uri, this.authorization);

  factory _Request.parse(
    List<String> arguments,
    Map<String, String> environment,
    Uri? server,
    DateTime? now,
  ) {
    if (arguments.length < 2 || arguments.length > 3) {
      throw const _ExportFailure(_usage);
    }
    final start = _parseDay(arguments[0]);
    final end = _parseDay(arguments[1]);
    final today = _dayOf((now ?? DateTime.now()).toUtc());
    if (end.isBefore(start)) {
      throw const _ExportFailure('the end date is before the start date.');
    }
    if (!end.isBefore(today)) {
      throw const _ExportFailure(
        'the end date must be over (in UTC), or its events would be missing. '
        'Yesterday is the last day you can export.',
      );
    }

    String required(String name) {
      final value = environment[name]?.trim() ?? '';
      if (value.isEmpty) {
        throw _ExportFailure('$name must be set in the environment.');
      }
      return value;
    }

    final username = required('MIXPANEL_SERVICE_ACCOUNT_USERNAME');
    final secret = required('MIXPANEL_SERVICE_ACCOUNT_SECRET');
    final projectId = required('MIXPANEL_PROJECT_ID');
    final region = (environment['MIXPANEL_REGION'] ?? 'us').trim();
    final address = _servers[region];
    if (address == null) {
      throw const _ExportFailure('MIXPANEL_REGION must be us, eu or in.');
    }
    // One extra day on each side, because older Mixpanel projects read these
    // dates in the project's timezone. The exact range is applied afterwards.
    return _Request._(
      start,
      end,
      Directory(arguments.length == 3 ? arguments[2] : 'analytics-export'),
      (server ?? Uri.parse(address)).replace(
        path: '/api/2.0/export',
        queryParameters: <String, String>{
          'project_id': projectId,
          'from_date': _formatDay(_addDays(start, -1)),
          'to_date': _formatDay(_addDays(end, 1)),
        },
      ),
      'Basic ${base64Encode(utf8.encode('$username:$secret'))}',
    );
  }

  /// First and last day, both included, in UTC.
  final DateTime start;
  final DateTime end;
  final Directory folder;
  final Uri uri;
  final String authorization;
}

Future<void> _export(_Request request, StringSink out) async {
  request.folder.createSync(recursive: true);
  final files = _monthlyFiles(request);
  final summary = _Summary();
  try {
    for (final file in files) {
      file.open();
    }
    await for (final line in _download(request)) {
      if (line.trim().isEmpty) continue;
      final event = _Event.parse(line);
      if (event.time.isBefore(request.start) ||
          !event.time.isBefore(_addDays(request.end, 1)) ||
          !summary.add(event)) {
        continue;
      }
      files.firstWhere((file) => file.contains(event.time)).add(event);
    }
    for (final file in files) {
      await file.close();
    }
    for (final file in files) {
      file.publish();
    }
  } finally {
    for (final file in files) {
      await file.discard();
    }
  }
  _report(files, summary, out);
}

Stream<String> _download(_Request request) async* {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 30);
  try {
    final get = await client.getUrl(request.uri);
    get
      ..followRedirects = false
      ..headers.set(HttpHeaders.authorizationHeader, request.authorization);
    // Mixpanel prepares the whole range before it answers.
    final response = await get.close().timeout(const Duration(minutes: 10));
    if (response.statusCode != HttpStatus.ok) {
      throw _ExportFailure(switch (response.statusCode) {
        401 || 403 =>
          'Mixpanel rejected the credentials. Check the service account, its '
              'role, the project ID and the region.',
        400 =>
          'Mixpanel rejected the request (400). Check the dates and '
              'MIXPANEL_PROJECT_ID.',
        429 =>
          'Mixpanel limits how often data can be exported. Wait an hour and '
              'try again.',
        final int status => 'Mixpanel answered with status $status.',
      });
    }
    yield* response
        .timeout(const Duration(minutes: 5))
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter());
  } finally {
    client.close(force: true);
  }
}

class _Event {
  _Event(this.name, this.time, this.properties);

  /// Fails on anything that isn't an event. Mixpanel can end a successful
  /// answer with an error text, and then the data isn't complete.
  factory _Event.parse(String line) {
    try {
      if (jsonDecode(line) case {
        'event': final String name,
        'properties': {'time': final num seconds} && final Map properties,
      }) {
        return _Event(
          name,
          DateTime.fromMillisecondsSinceEpoch(
            (seconds * 1000).round(),
            isUtc: true,
          ),
          properties.cast<String, dynamic>(),
        );
      }
    } on FormatException {
      // Reported below.
    }
    throw const _ExportFailure(
      'Mixpanel sent something that is not an event, so the data may be '
      'incomplete. Try again.',
    );
  }

  final String name;
  final DateTime time;
  final Map<String, dynamic> properties;
}

/// What the person needs to know after the export.
class _Summary {
  final Set<(String, Object?, DateTime, Object)> _seen = {};
  final Set<String> omittedProperties = <String>{};
  final Set<String> unknownEvents = <String>{};
  final List<int> _delaysInMinutes = <int>[];

  /// Whether [event] is new. The raw export can contain an event twice.
  bool add(_Event event) {
    final insertId = event.properties[r'$insert_id'];
    if (insertId is Object &&
        !_seen.add((
          event.name,
          event.properties['distinct_id'],
          event.time,
          insertId,
        ))) {
      return false;
    }
    final approved = approvedAnalyticsEvents[event.name];
    if (approved == null) unknownEvents.add(event.name);
    omittedProperties.addAll(
      event.properties.keys.where(
        (name) =>
            name != 'time' &&
            !_fixedColumns.containsKey(name) &&
            !(approved?.contains(name) ?? false),
      ),
    );
    if (event.properties['mp_processing_time_ms'] case final num received) {
      final delay = received - event.time.millisecondsSinceEpoch;
      _delaysInMinutes.add(delay ~/ Duration.millisecondsPerMinute);
    }
    return true;
  }

  /// Events normally reach Mixpanel within minutes. A typical gap of more than
  /// half an hour means the times are in another timezone.
  bool get timesLookShifted {
    if (_delaysInMinutes.length < 20) return false;
    _delaysInMinutes.sort();
    return _delaysInMinutes[_delaysInMinutes.length ~/ 2].abs() > 30;
  }
}

class _MonthlyFile {
  _MonthlyFile(Directory folder, this._first, this._last)
    : _target = File(
        '${folder.path}/usage_${_formatDay(_first)}_${_formatDay(_last)}.csv',
      );

  static final List<String> _properties = <String>{
    for (final names in approvedAnalyticsEvents.values) ...names,
  }.toList();

  final DateTime _first;
  final DateTime _last;
  final File _target;
  late final File _partial = File('${_target.path}.part');
  IOSink? _sink;
  int rows = 0;

  String get path => _target.path;

  bool contains(DateTime time) =>
      !time.isBefore(_first) && time.isBefore(_addDays(_last, 1));

  void open() {
    _partial.writeAsStringSync('');
    final sink = _sink = _partial.openWrite();
    // A write that fails, as on a full disk, is reported by [close].
    sink.done.ignore();
    // Tells Excel the file is UTF-8, so Hebrew and Arabic are readable.
    sink.write('\uFEFF');
    _write(<Object?>[
      'time_utc',
      'event',
      ..._fixedColumns.values,
      // Prefixed, because one event has a property called "platform" too.
      for (final name in _properties) 'property: $name',
    ]);
  }

  void add(_Event event) {
    final approved = approvedAnalyticsEvents[event.name] ?? const <String>{};
    rows++;
    _write(<Object?>[
      event.time.toIso8601String().substring(0, 19).replaceFirst('T', ' '),
      event.name,
      for (final name in _fixedColumns.keys) event.properties[name],
      for (final name in _properties)
        approved.contains(name) ? event.properties[name] : null,
    ]);
  }

  void _write(List<Object?> cells) =>
      _sink!.write('${cells.map(_cell).join(',')}\r\n');

  Future<void> close() async {
    await _sink?.close();
    _sink = null;
  }

  void publish() => _partial.renameSync(_target.path);

  Future<void> discard() async {
    try {
      await close();
    } on IOException {
      // The first problem is the one that is reported.
    }
    if (_partial.existsSync()) _partial.deleteSync();
  }
}

List<_MonthlyFile> _monthlyFiles(_Request request) {
  final files = <_MonthlyFile>[];
  var first = request.start;
  while (!first.isAfter(request.end)) {
    final endOfMonth = DateTime.utc(first.year, first.month + 1, 0);
    final last = endOfMonth.isAfter(request.end) ? request.end : endOfMonth;
    files.add(_MonthlyFile(request.folder, first, last));
    first = _addDays(last, 1);
  }
  return files;
}

String _cell(Object? value) {
  var text = switch (value) {
    null => '',
    Map() || List() => jsonEncode(value),
    _ => '$value',
  };
  // Excel would run such a text as a formula.
  if (value is String && text.startsWith(RegExp(r'[=+\-@\t\r]'))) {
    text = "'$text";
  }
  return text.contains(RegExp('[",\r\n]'))
      ? '"${text.replaceAll('"', '""')}"'
      : text;
}

void _report(List<_MonthlyFile> files, _Summary summary, StringSink out) {
  for (final file in files) {
    out.writeln('${file.path}: ${file.rows} events');
    if (file.rows >= _excelRowLimit) {
      out.writeln(
        '  Warning: Excel shows only the first $_excelRowLimit rows.',
      );
    }
  }
  if (summary.unknownEvents.isNotEmpty) {
    final names = (summary.unknownEvents.toList()..sort()).join(', ');
    out.writeln('Events not on the approved list, without details: $names');
  }
  final omitted = summary.omittedProperties.toList()..sort();
  out.writeln(
    'Properties left out: ${omitted.isEmpty ? 'none' : omitted.join(', ')}',
  );
  if (summary.timesLookShifted) {
    out.writeln(
      'Warning: the times do not look like UTC. See "Times" in '
      'docs/analytics-export.md before you share these files.',
    );
  }
}

DateTime _parseDay(String text) {
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(text);
  if (match != null) {
    final day = DateTime.utc(
      int.parse(match[1]!),
      int.parse(match[2]!),
      int.parse(match[3]!),
    );
    if (_formatDay(day) == text) return day;
  }
  throw _ExportFailure('"$text" is not a date like 2026-12-31.\n$_usage');
}

DateTime _dayOf(DateTime time) => DateTime.utc(time.year, time.month, time.day);

DateTime _addDays(DateTime day, int days) =>
    DateTime.utc(day.year, day.month, day.day + days);

String _formatDay(DateTime day) => day.toIso8601String().substring(0, 10);
