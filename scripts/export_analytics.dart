import 'dart:io';

import '_analytics_export.dart';

/// Exports usage data to one CSV file per month. See docs/analytics-export.md.
///
///     dart run scripts/export_analytics.dart 2026-12-01 2026-12-31
Future<void> main(List<String> arguments) async {
  exitCode = await runAnalyticsExport(
    arguments: arguments,
    environment: Platform.environment,
    out: stdout,
    err: stderr,
  );
}
