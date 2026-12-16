import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/auth_user_model.dart';
import 'api_config.dart';
import 'language_service.dart';

/// Pick the Tamil or English text for the user's chosen app language.
String _t(String ta, String en) => LanguageService.instance.tr(ta, en);

class AuthService extends ChangeNotifier {
  static const String _keyToken = 'agaram_auth_token';
  static const String _keyUser = 'agaram_auth_user';

  AuthUserModel? _currentUser;
  String? _token;
  bool _isLoading = false;
  /// Web OAuth client ID (Google Cloud → Clients → "Web – backend").
  /// Passing it as serverClientId makes Android/iOS return an idToken that the
  /// backend verifies; it must match GOOGLE_CLIENT_ID in backend/.env.
  static const String _googleWebClientId =
      '586174142884-m3a6d580k1m54g4nt1nkp5st492nr8k5.apps.googleusercontent.com';

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    // Web needs the OAuth client ID as clientId; Android uses it as serverClientId.
    clientId: kIsWeb ? _googleWebClientId : null,
    serverClientId: kIsWeb ? null : _googleWebClientId,
  );

  AuthUserModel? get currentUser => _currentUser;
  String? get token => _token;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;
  bool get isLoading => _isLoading;

  AuthService() {
    loadSession();
  }

  /// Load session from SharedPreferences
  Future<bool> loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _token = prefs.getString(_keyToken);
      final userJsonStr = prefs.getString(_keyUser);

      if (userJsonStr != null && userJsonStr.isNotEmpty) {
        final Map<String, dynamic> userMap = jsonDecode(userJsonStr);
        _currentUser = AuthUserModel.fromJson(userMap, token: _token);
      }

      notifyListeners();
      return isAuthenticated;
    } catch (e) {
      debugPrint('Error loading auth session: $e');
      return false;
    }
  }

  /// Register a new user
  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    _isLoading = true;
    notifyListeners();

    final candidates = ApiConfig.candidateBaseUrls;
    http.Response? response;

    final Map<String, dynamic> bodyPayload = {
      'name': name.trim(),
      'email': email.trim().toLowerCase(),
      'password': password,
    };
    if (phone != null && phone.trim().isNotEmpty) {
      bodyPayload['phone'] = phone.trim();
    }

    for (final base in candidates) {
      try {
        final url = Uri.parse('$base/users/register');
        final res = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(bodyPayload),
        ).timeout(const Duration(seconds: 12));

        ApiConfig.setWorkingBaseUrl(base);
        response = res;
        break;
      } on SocketException catch (_) {
        continue;
      } on TimeoutException catch (_) {
        continue;
      } catch (_) {
        continue;
      }
    }

    if (response == null) {
      _isLoading = false;
      notifyListeners();
      return AuthResult.failure(
        _t('சேவையகத்துடன் இணைக்க முடியவில்லை. இணைய இணைப்பை சரிபார்க்கவும்.', 'Could not connect to the server. Please check your internet connection.'),
      );
    }

    try {
      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = responseData['data'] as Map<String, dynamic>;
        final token = data['token']?.toString() ?? '';
        final userMap = data['user'] as Map<String, dynamic>;
        final user = AuthUserModel.fromJson(userMap, token: token);

        await _persistSession(token, user);
        _isLoading = false;
        notifyListeners();

        return AuthResult.success(user, _t('பதிவு வெற்றிகரமாக முடிந்தது!', 'Registration successful!'));
      } else if (response.statusCode == 409) {
        _isLoading = false;
        notifyListeners();
        return AuthResult.failure(
          _t('இந்த மின்னஞ்சல் ஏற்கனவே பதிவு செய்யப்பட்டுள்ளது.', 'This email is already registered.'),
        );
      } else {
        _isLoading = false;
        notifyListeners();
        final msg = responseData['message']?.toString() ?? _t('பதிவு செய்வதில் சிக்கல் ஏற்பட்டது', 'There was a problem with registration');
        return AuthResult.failure(_translateError(msg));
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return AuthResult.failure(_t('சேவையில் தற்காலிக சிக்கல் ஏற்பட்டுள்ளது.', 'Temporary service problem. Please try again.'));
    }
  }

  /// Login with email and password
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final candidates = ApiConfig.candidateBaseUrls;
    http.Response? response;

    for (final base in candidates) {
      try {
        final url = Uri.parse('$base/users/login');
        final res = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'email': email.trim().toLowerCase(),
            'password': password,
          }),
        ).timeout(const Duration(seconds: 12));

        ApiConfig.setWorkingBaseUrl(base);
        response = res;
        break;
      } on SocketException catch (_) {
        continue;
      } on TimeoutException catch (_) {
        continue;
      } catch (_) {
        continue;
      }
    }

    if (response == null) {
      _isLoading = false;
      notifyListeners();
      return AuthResult.failure(
        _t('சேவையகத்துடன் இணைக்க முடியவில்லை. இணைய இணைப்பை சரிபார்க்கவும்.', 'Could not connect to the server. Please check your internet connection.'),
      );
    }

    try {
      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final data = responseData['data'] as Map<String, dynamic>;
        final token = data['token']?.toString() ?? '';
        final userMap = data['user'] as Map<String, dynamic>;
        final user = AuthUserModel.fromJson(userMap, token: token);

        await _persistSession(token, user);
        _isLoading = false;
        notifyListeners();

        return AuthResult.success(user, _t('உள்நுழைவு வெற்றிகரமாக முடிந்தது!', 'Login successful!'));
      } else if (response.statusCode == 401) {
        _isLoading = false;
        notifyListeners();
        return AuthResult.failure(_t('மின்னஞ்சல் அல்லது கடவுச்சொல் தவறாக உள்ளது.', 'Incorrect email or password.'));
      } else {
        _isLoading = false;
        notifyListeners();
        final msg = responseData['message']?.toString() ?? _t('உள்நுழைவு தோல்வியடைந்தது', 'Login failed');
        return AuthResult.failure(_translateError(msg));
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return AuthResult.failure(_t('சேவையில் தற்காலிக சிக்கல் ஏற்பட்டுள்ளது.', 'Temporary service problem. Please try again.'));
    }
  }

  /// Google Sign-In (Opens native Google account selector popup)
  Future<AuthResult> signInWithGoogle() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Force Google account chooser so user can select or switch account
      try {
        await _googleSignIn.signOut();
      } catch (_) {}

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        // User cancelled popup
        _isLoading = false;
        notifyListeners();
        // Empty message = cancelled; the login screen shows nothing.
        return AuthResult.failure('');
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final String? idToken = googleAuth.idToken;
      if (idToken == null || idToken.isEmpty) {
        // Backend accepts only a verified Google idToken.
        _isLoading = false;
        notifyListeners();
        return AuthResult.failure(_t('Google உள்நுழைவு சரிபார்ப்பு தோல்வி. மீண்டும் முயற்சிக்கவும்.', 'Google sign-in verification failed. Please try again.'));
      }

      final Map<String, dynamic> payload = {
        'idToken': idToken,
        'email': googleUser.email,
        'name': googleUser.displayName ?? '',
        'photoUrl': googleUser.photoUrl ?? 'assets/images/welcome.png',
        'googleId': googleUser.id,
      };

      final candidates = ApiConfig.candidateBaseUrls;
      http.Response? response;

      for (final base in candidates) {
        try {
          final url = Uri.parse('$base/users/google-login');
          final res = await http.post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(payload),
          ).timeout(const Duration(seconds: 12));

          ApiConfig.setWorkingBaseUrl(base);
          response = res;
          break;
        } on SocketException catch (_) {
          continue;
        } on TimeoutException catch (_) {
          continue;
        } catch (_) {
          continue;
        }
      }

      if (response == null) {
        _isLoading = false;
        notifyListeners();
        return AuthResult.failure(
          _t('சேவையகத்துடன் இணைக்க முடியவில்லை. இணைய இணைப்பை சரிபார்க்கவும்.', 'Could not connect to the server. Please check your internet connection.'),
        );
      }

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = responseData['data'] as Map<String, dynamic>;
        final token = data['token']?.toString() ?? '';
        final userMap = data['user'] as Map<String, dynamic>;
        final user = AuthUserModel.fromJson(userMap, token: token);

        await _persistSession(token, user);
        _isLoading = false;
        notifyListeners();

        return AuthResult.success(user, _t('Google மூலம் வெற்றிகரமாக உள்நுழைந்துவிட்டது!', 'Signed in with Google successfully!'));
      } else {
        _isLoading = false;
        notifyListeners();
        final msg = responseData['message']?.toString() ?? _t('Google உள்நுழைவு தோல்வியடைந்தது', 'Google sign-in failed');
        return AuthResult.failure(_translateError(msg));
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      debugPrint('Google Sign-In Error: $e');
      return AuthResult.failure(_t('Google உள்நுழைவில் பிழை ஏற்பட்டது: $e', 'Google sign-in error: $e'));
    }
  }

  /// Permanently delete the signed-in account and its data on the server,
  /// then clear the local session. Returns null on success, or an error
  /// message (Tamil) to show the user.
  Future<String?> deleteAccount() async {
    if (_token == null) await loadSession();
    final token = _token;
    if (token == null || token.isEmpty) {
      return _t('உள்நுழைவு காலாவதியானது. மீண்டும் உள்நுழைந்து முயற்சிக்கவும்.', 'Your session has expired. Please log in again.');
    }
    try {
      final res = await http.delete(
        Uri.parse('${ApiConfig.baseUrl}/users/me'),
        headers: {'Authorization': 'Bearer $token'},
      ).timeout(const Duration(seconds: 15));
      // 404 = already gone on the server; treat as deleted.
      if (res.statusCode == 200 || res.statusCode == 404) {
        await logout();
        return null;
      }
      if (res.statusCode == 401) {
        return _t('உள்நுழைவு காலாவதியானது. மீண்டும் உள்நுழைந்து முயற்சிக்கவும்.', 'Your session has expired. Please log in again.');
      }
      return _t('கணக்கை நீக்க முடியவில்லை. பிறகு முயற்சிக்கவும்.', 'Could not delete the account. Please try later.');
    } catch (e) {
      debugPrint('Delete account error: $e');
      return _t('சேவையகத்துடன் இணைக்க முடியவில்லை. இணைய இணைப்பை சரிபார்க்கவும்.', 'Could not connect to the server. Please check your internet connection.');
    }
  }

  /// Logout and clear storage
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_keyToken);
      await prefs.remove(_keyUser);
    } catch (e) {
      debugPrint('Error clearing auth session: $e');
    } finally {
      _token = null;
      _currentUser = null;
      notifyListeners();
    }
  }

  Future<void> _persistSession(String token, AuthUserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, token);
    await prefs.setString(_keyUser, jsonEncode(user.toJson()));
    _token = token;
    _currentUser = user;
  }

  String _translateError(String raw) {
    if (raw.contains('already registered') || raw.contains('ஏற்கனவே பதிவு')) {
      return _t('இந்த மின்னஞ்சல் ஏற்கனவே பதிவு செய்யப்பட்டுள்ளது.', 'This email is already registered.');
    }
    if (raw.contains('Invalid credentials') || raw.contains('தவறாக உள்ளது')) {
      return _t('மின்னஞ்சல் அல்லது கடவுச்சொல் தவறாக உள்ளது.', 'Incorrect email or password.');
    }
    if (raw.contains('Email') && raw.contains('required')) {
      return _t('மின்னஞ்சல் முகவரி தேவை.', 'Email address is required.');
    }
    if (raw.contains('Password') && raw.contains('required')) {
      return _t('கடவுச்சொல் தேவை.', 'Password is required.');
    }
    if (raw.contains('at least 6 characters')) {
      return _t('கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்.', 'Password must be at least 6 characters.');
    }
    return raw;
  }
}

class AuthResult {
  final bool isSuccess;
  final AuthUserModel? user;
  final String message;

  const AuthResult._({
    required this.isSuccess,
    this.user,
    required this.message,
  });

  factory AuthResult.success(AuthUserModel user, [String message = '']) {
    return AuthResult._(isSuccess: true, user: user, message: message);
  }

  factory AuthResult.failure(String errorMessage) {
    return AuthResult._(isSuccess: false, message: errorMessage);
  }
}
