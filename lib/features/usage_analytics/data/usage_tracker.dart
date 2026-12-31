import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/usage_analytics/data/usage_page.dart';
import 'package:mazilon/util/async/analytics_service.dart';

/// The one tracker of the running app. It lives as long as the other services.
UsageTracker get usageTracker {
  final services = GetIt.instance;
  if (!services.isRegistered<UsageTracker>()) {
    services.registerSingleton<UsageTracker>(UsageTracker());
  }
  return services<UsageTracker>();
}

/// Counts sessions and visits to the main pages.
///
/// A session is one continuous use of the app, and a visit belongs to one
/// session. Nothing here waits for analytics or fails because of it.
class UsageTracker {
  @visibleForTesting
  static DateTime Function() debugClock = DateTime.now;

  DateTime? _sessionStart;
  UsagePage? _page;
  UsagePage? _onTop;
  ({UsagePage page, DateTime start})? _visit;

  /// The app came to the foreground. Does nothing during a session, as after
  /// a short interruption that never sent the app to the background.
  void startSession() {
    if (_sessionStart != null) return;
    _sessionStart = debugClock();
    _trackUsage('Session started');
    _updateVisit();
  }

  /// The app went to the background or closed.
  void endSession() {
    final start = _sessionStart;
    if (start == null) return;
    _closeVisit();
    _sessionStart = null;
    _trackUsage('Session Ended', {'duration_seconds': _secondsSince(start)});
  }

  /// The main screen appeared with [page], and nothing is on top of it.
  void startAt(UsagePage page) {
    _onTop = null;
    showPage(page);
  }

  /// [page] replaced the main page.
  void showPage(UsagePage page) {
    _page = page;
    _updateVisit();
  }

  /// [page] opened above the main page, which is still there.
  void openOnTop(UsagePage page) {
    _onTop = page;
    _updateVisit();
  }

  /// The page above closed and the main page is visible again.
  void closeOnTop() {
    _onTop = null;
    _updateVisit();
  }

  void _updateVisit() {
    final page = _onTop ?? _page;
    if (_sessionStart == null || page == null || page == _visit?.page) return;
    _closeVisit();
    _visit = (page: page, start: debugClock());
    _trackUsage('Page opened', {'page': page.id});
  }

  void _closeVisit() {
    final visit = _visit;
    if (visit == null) return;
    _visit = null;
    _trackUsage('Page closed', {
      'page': visit.page.id,
      'duration_seconds': _secondsSince(visit.start),
    });
  }

  /// Never negative, also when the device clock was moved back.
  int _secondsSince(DateTime start) {
    final seconds = debugClock().difference(start).inSeconds;
    return seconds < 0 ? 0 : seconds;
  }

  void _trackUsage(String event, [Map<String, dynamic>? properties]) {
    final services = GetIt.instance;
    if (!services.isRegistered<AnalyticsService>()) return;
    unawaited(
      Future<void>.sync(
        () => services<AnalyticsService>().trackEvent(event, properties),
      ).catchError((Object _) {}),
    );
  }
}
