import 'package:shared_preferences/shared_preferences.dart';

import '../data/terms_content.dart';

/// Remembers whether the user accepted the current Terms & Privacy Policy.
class TermsService {
  static final TermsService instance = TermsService._();
  TermsService._();

  static const String _versionKey = 'accepted_terms_version';
  static const String _acceptedAtKey = 'accepted_terms_at';

  bool _hasAccepted = false;
  bool get hasAccepted => _hasAccepted;

  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _hasAccepted = prefs.getString(_versionKey) == termsVersion;
    } catch (_) {
      _hasAccepted = false;
    }
  }

  Future<void> accept() async {
    _hasAccepted = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_versionKey, termsVersion);
      await prefs.setString(
        _acceptedAtKey,
        DateTime.now().toUtc().toIso8601String(),
      );
    } catch (_) {}
  }
}
