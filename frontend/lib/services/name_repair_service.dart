import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'tamil_transliteration_service.dart';

/// Older app builds converted an English name to Tamil script automatically
/// ("karthik" -> "கார்த்திக்") and saved only the Tamil version, on the device
/// and on the server. Names are now kept exactly as typed; this puts back the
/// English name wherever it can still be found.
///
/// A Tamil name is replaced only when it is exactly the automatic conversion
/// of an English name we still have, so a name the user typed in Tamil stays.
class NameRepairService {
  NameRepairService._();

  static final RegExp _tamil = RegExp(r'[஀-௿]');
  static final RegExp _latin = RegExp(r'[A-Za-z]');

  static const String _keyProgress = 'agaram_user_progress';
  static const String _keyProfile = 'agaram_user_profile';
  static const String _keyAuthUser = 'agaram_auth_user';

  /// The English name that [stored] was automatically converted from, if it
  /// is one of [candidates]; otherwise null.
  static String? englishFor(String? stored, Iterable<String?> candidates) {
    final s = stored?.trim() ?? '';
    if (s.isEmpty || !_tamil.hasMatch(s)) return null;
    for (final c in candidates) {
      final t = c?.trim() ?? '';
      if (t.isEmpty || !_latin.hasMatch(t)) continue;
      if (TamilTransliterationService.toTamil(t) == s) return t;
    }
    return null;
  }

  /// Use the English name from the device (or [fallback]) when [name], e.g.
  /// from the server, is only its automatic Tamil conversion.
  static String preferTyped(String name, Iterable<String?> fallback) =>
      englishFor(name, fallback) ?? name;

  /// Fix the names saved on this device. Run at startup before AuthService and
  /// ProgressService read them; the next progress sync sends the fixed name
  /// to the server too.
  static Future<void> repairSavedNames() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final docs = <String, Map<String, dynamic>>{};
      for (final key in [_keyProgress, _keyProfile, _keyAuthUser]) {
        final raw = prefs.getString(key);
        if (raw == null || raw.isEmpty) continue;
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) docs[key] = decoded;
      }

      String? nameOf(String key) => docs[key]?[key == _keyProgress ? 'childName' : 'name'] as String?;
      final candidates = [_keyAuthUser, _keyProgress, _keyProfile].map(nameOf).toList();

      for (final key in docs.keys) {
        final field = key == _keyProgress ? 'childName' : 'name';
        final english = englishFor(docs[key]![field] as String?, candidates);
        if (english == null) continue;
        docs[key]![field] = english;
        await prefs.setString(key, jsonEncode(docs[key]));
        debugPrint('Restored English name "$english" in $key');
      }
    } catch (e) {
      debugPrint('Name repair skipped: $e');
    }
  }
}
