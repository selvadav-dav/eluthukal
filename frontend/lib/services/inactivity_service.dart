import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_service.dart';

/// Matches the server: accounts unused for 6 months are deleted there
/// (backend/src/services/inactiveUserService.js). When the app is opened
/// after that long, the local copy of the user's data is removed too and the
/// user is signed out. App settings (language, accepted terms) are kept.
class InactivityService {
  InactivityService._();

  static const String _keyLastOpened = 'agaram_last_opened_at';
  static const int inactiveMonths = 6;

  /// Keys that hold the learner's own data on this device.
  static const List<String> _userDataKeys = [
    'agaram_user_progress',
    'agaram_writing_practices',
    'agaram_user_profile',
    'agaram_balloon_pop_progress_v1',
  ];
  static const String _unlockKeyPrefix = 'agaram_content_unlocked_';

  /// Call at startup after [AuthService.loadSession] and before
  /// ProgressService is created. Returns true if data was cleared.
  static Future<bool> enforce(AuthService auth) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      final lastMs = prefs.getInt(_keyLastOpened);
      await prefs.setInt(_keyLastOpened, now.millisecondsSinceEpoch);

      if (lastMs == null) return false; // first launch since this feature
      final last = DateTime.fromMillisecondsSinceEpoch(lastMs);
      final cutoff = DateTime(now.year, now.month - inactiveMonths, now.day,
          now.hour, now.minute);
      if (!last.isBefore(cutoff)) return false;

      await auth.logout();
      for (final key in _userDataKeys) {
        await prefs.remove(key);
      }
      for (final key in prefs.getKeys().toList()) {
        if (key.startsWith(_unlockKeyPrefix)) await prefs.remove(key);
      }
      debugPrint('App unused for $inactiveMonths+ months: local user data cleared.');
      return true;
    } catch (e) {
      debugPrint('Inactivity check failed: $e');
      return false;
    }
  }
}
