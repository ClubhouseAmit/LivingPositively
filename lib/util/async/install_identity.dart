import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers which installation the random analytics ID belongs to.
///
/// Android can restore the ID from a backup after a reinstall or on another
/// phone. The time of installation is new then, which gives it away. iPhones
/// remove the ID together with the app.
class InstallIdentity {
  const InstallIdentity();

  static const String _key = 'analytics.identityInstall';
  static const String _expired = 'expired';

  /// Whether this installation needs a new ID before it sends anything.
  Future<bool> isExpired() async {
    final prefs = await SharedPreferences.getInstance();
    final owner = prefs.getString(_key);
    if (owner == null) {
      // The first start, or the first with a version that remembers this.
      await prefs.setString(_key, await _installation());
      return false;
    }
    return owner == _expired || owner != await _installation();
  }

  /// Asks for a new ID, also after the app was closed before it got one.
  Future<void> expire() async {
    await (await SharedPreferences.getInstance()).setString(_key, _expired);
  }

  /// The current ID was made for this installation.
  Future<void> renewed() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, await _installation());
  }

  Future<String> _installation() async {
    if (defaultTargetPlatform != TargetPlatform.android) return 'this';
    final info = await PackageInfo.fromPlatform();
    return '${info.installTime?.millisecondsSinceEpoch ?? 'this'}';
  }
}
