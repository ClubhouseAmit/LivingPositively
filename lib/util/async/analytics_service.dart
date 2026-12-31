import 'dart:async';

import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:get_it/get_it.dart';
import 'package:mazilon/util/async/install_identity.dart';
import 'package:mazilon/util/async/logger_service.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';

const _mixpanelProjectToken = String.fromEnvironment('MIXPANEL_PROJECT_TOKEN');

abstract class AnalyticsService {
  Future<void> init();
  Future<void> trackEvent(String eventName, [Map<String, dynamic>? properties]);
}

/// Analytics that knows an install by a random ID.
abstract interface class AnalyticsIdentity {
  /// Gives the install a new random ID for every later event.
  Future<void> resetIdentity();
}

/// Separates later usage data from what this install sent so far. Used when
/// people reset their data or delete their account, which it never blocks.
void resetAnalyticsIdentity() {
  final services = GetIt.instance;
  if (!services.isRegistered<AnalyticsService>()) return;
  final analytics = services<AnalyticsService>();
  if (analytics is AnalyticsIdentity) {
    unawaited((analytics as AnalyticsIdentity).resetIdentity());
  }
}

class MixPanelService implements AnalyticsService, AnalyticsIdentity {
  /// Without [identity], a restored or unfinished identity isn't noticed.
  MixPanelService({this._identity});

  final InstallIdentity? _identity;
  Future<void> _identityExpired = Future<void>.value();
  @visibleForTesting
  static String? debugProjectTokenOverride;
  @visibleForTesting
  static DateTime Function() debugClock = DateTime.now;

  late Mixpanel _mixpanel;
  bool _isInitialized = false;
  Future<void>? _initialization;
  int _startupGeneration = 0;
  bool _startupTimedOut = false;
  // A null name is a request for a new identity, kept in order with the events.
  final _pendingEvents = <({String? name, Map<String, dynamic>? properties})>[];
  DateTime? _lastFailure;
  final _reportedStartupConditions = <String>{};
  bool _deliveryFailureReported = false;
  String key = "";
  @override
  Future<void> init() {
    if (_isInitialized) return Future<void>.value();
    if (_lastFailure case final failed?) {
      if (debugClock().difference(failed) < const Duration(minutes: 1)) {
        return Future<void>.value();
      }
    }
    return _initialization ??= _initialize();
  }

  Future<void> _initialize() async {
    final token = debugProjectTokenOverride ?? _mixpanelProjectToken;
    if (token.isEmpty || _isInitialized) return;
    key = token;
    final generation = ++_startupGeneration;
    // Retain late results until a retry supersedes this startup attempt.
    await _startNative(generation).timeout(
      const Duration(seconds: 5),
      onTimeout: () {
        if (generation != _startupGeneration || _isInitialized) return;
        _startupTimedOut = true;
        _lastFailure = debugClock();
        _initialization = null;
        _reportStartupCondition('Mixpanel startup timed out');
      },
    );
  }

  Future<void> _startNative(int generation) async {
    final Mixpanel mixpanel;
    try {
      mixpanel = await Mixpanel.init(key, trackAutomaticEvents: false);
    } catch (_) {
      if (generation != _startupGeneration) return;
      _startupTimedOut = false;
      _lastFailure = debugClock();
      _pendingEvents.removeWhere((event) => event.name != null);
      _initialization = null;
      _reportStartupCondition('Mixpanel initialization failed');
      return;
    }
    if (generation != _startupGeneration) return;
    _mixpanel = mixpanel;
    // Before any event, so that none is sent under an ID from a backup.
    if (_identity != null) await _renewExpiredIdentity(mixpanel);
    if (generation != _startupGeneration) return;
    // Keep new events in the same FIFO until every older startup event settles.
    while (generation == _startupGeneration && _pendingEvents.isNotEmpty) {
      final event = _pendingEvents.removeAt(0);
      try {
        if (event.name case final name?) {
          await mixpanel.track(name, properties: event.properties);
        } else {
          await _renewIdentity(mixpanel);
        }
      } catch (_) {
        // A rejected event must not discard the rest or invalidate a ready SDK.
        if (generation == _startupGeneration) {
          _reportDeliveryFailure('Mixpanel startup event delivery failed');
        }
      }
    }
    if (generation == _startupGeneration) {
      _isInitialized = true;
      _lastFailure = null;
      _startupTimedOut = false;
    }
  }

  Future<void> _renewExpiredIdentity(Mixpanel mixpanel) async {
    try {
      if (await _identity!.isExpired()) await _renewIdentity(mixpanel);
    } catch (_) {
      _reportDeliveryFailure('Mixpanel identity check failed');
    }
  }

  Future<void> _renewIdentity(Mixpanel mixpanel) async {
    await mixpanel.reset();
    await _identityExpired;
    await _identity?.renewed();
  }

  void _reportDeliveryFailure(String message) {
    if (_deliveryFailureReported) return;
    _deliveryFailureReported = true;
    _reportDiagnostic(message);
  }

  void _reportStartupCondition(String message) {
    if (!_reportedStartupConditions.add(message)) return;
    _reportDiagnostic(message);
  }

  void _reportDiagnostic(String message) {
    debugPrint(message);
    final services = GetIt.instance;
    if (!services.isRegistered<IncidentLoggerService>()) return;
    unawaited(
      Future<void>.sync(
        () => services<IncidentLoggerService>().captureLog(
          StateError(message),
          stackTrace: StackTrace.current,
        ),
      ).catchError((_) {}),
    );
  }

  @override
  Future<void> trackEvent(
    String eventName, [
    Map<String, dynamic>? properties,
  ]) async {
    if ((debugProjectTokenOverride ?? _mixpanelProjectToken).isEmpty) return;
    if (_isInitialized) {
      // Callers don't wait for analytics, so nobody else handles a failure.
      try {
        await _mixpanel.track(eventName, properties: properties);
      } catch (_) {
        _reportDeliveryFailure('Mixpanel event delivery failed');
      }
      return;
    }
    if (_lastFailure case final failed?) {
      if (!_startupTimedOut &&
          debugClock().difference(failed) < const Duration(minutes: 1)) {
        return;
      }
    }
    if (_pendingEvents.where((event) => event.name != null).length == 64) {
      _pendingEvents.removeAt(
        _pendingEvents.indexWhere((event) => event.name != null),
      );
      _reportStartupCondition('Mixpanel startup event buffer exceeded');
    }
    final capturedProperties = <String, dynamic>{
      'time': debugClock().millisecondsSinceEpoch,
      ...?properties,
    };
    _pendingEvents.add((name: eventName, properties: capturedProperties));
    await init();
  }

  @override
  Future<void> resetIdentity() async {
    if ((debugProjectTokenOverride ?? _mixpanelProjectToken).isEmpty) return;
    // Saved too, so that closing the app now can't bring the old ID back.
    _identityExpired = Future<void>.sync(
      () => _identity?.expire(),
    ).catchError((Object _) {});
    if (_isInitialized) {
      try {
        await _renewIdentity(_mixpanel);
      } catch (_) {
        _reportDeliveryFailure('Mixpanel identity reset failed');
      }
      return;
    }
    // Kept until startup succeeds, even when events are dropped.
    _pendingEvents.add((name: null, properties: null));
    await init();
  }

  Mixpanel get mixpanel => _mixpanel;
}
