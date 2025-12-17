import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config.dart' as config;
import 'fcm_service.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _emailKey = 'user_email';
  static const String _languageKey = 'selected_language';

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_isLoggedInKey) ?? false;
    } catch (e) {
      return false;
    }
  }

  // Get stored auth token
  static Future<String?> getToken() async {
    try {
      return await _storage.read(key: _tokenKey);
    } catch (e) {
      return null;
    }
  }

  // Get stored user data
  static Future<Map<String, dynamic>?> getUserData() async {
    try {
      final userDataString = await _storage.read(key: _userKey);
      if (userDataString != null) {
        return json.decode(userDataString);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Get stored email
  static Future<String?> getStoredEmail() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_emailKey);
    } catch (e) {
      return null;
    }
  }

  // Login user
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      // Get FCM token
      final fcmToken = FCMService().fcmToken;
      print('📱 FCM Token during login: ${fcmToken != null ? "${fcmToken.substring(0, 30)}..." : "null"}');
      
      final response = await http.post(
        Uri.parse('${config.ApiConfig.baseUrl}/api/auth/login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'email': email,
          'password': password,
          if (fcmToken != null) 'fcm_token': fcmToken,
        }),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        // Store token and user data
        await _storage.write(key: _tokenKey, value: data['token']);
        await _storage.write(key: _userKey, value: json.encode(data['user']));
        
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_isLoggedInKey, true);
        await prefs.setString(_emailKey, email);
        
        // Store language from user data
        final user = data['user'];
        if (user != null && user['language'] != null) {
          await prefs.setString(_languageKey, user['language']);
        }

        try {
          await FCMService().sendTokenToBackend();
        } catch (e) {
          print('⚠️ Failed to send FCM token after login: $e');
        }

        return {
          'success': true,
          'message': 'Login successful',
          'user': data['user'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Register user
  static Future<Map<String, dynamic>> register(
    String firstName,
    String middleName,
    String lastName,
    String email,
    String password,
    String confirmPassword,
    String country,
    String state,
  ) async {
    try {
      if (password != confirmPassword) {
        return {
          'success': false,
          'message': 'Passwords do not match',
        };
      }

      if (password.length < 6) {
        return {
          'success': false,
          'message': 'Password must be at least 6 characters long',
        };
      }

      // Get FCM token
      final fcmToken = FCMService().fcmToken;
      print('📱 FCM Token during register: ${fcmToken != null ? "${fcmToken.substring(0, 30)}..." : "null"}');
      
      print('📝 Attempting registration for: $email');
      print('🌐 API URL: ${config.ApiConfig.baseUrl}/api/auth/register');
      
      final response = await http.post(
        Uri.parse('${config.ApiConfig.baseUrl}/api/auth/register'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'first_name': firstName,
          'middle_name': middleName.isNotEmpty ? middleName : null,
          'last_name': lastName,
          'email': email,
          'password': password,
          'country': country,
          'state': state,
          if (fcmToken != null) 'fcm_token': fcmToken,
        }),
      );

      print('📡 Response status: ${response.statusCode}');
      print('📡 Response body: ${response.body}');

      final data = json.decode(response.body);

      if (response.statusCode == 201 && data['success'] == true) {
        // Store token and user data
        await _storage.write(key: _tokenKey, value: data['token']);
        await _storage.write(key: _userKey, value: json.encode(data['user']));
        
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_isLoggedInKey, true);
        await prefs.setString(_emailKey, email);
        
        // Store language from user data (defaults to 'en')
        final user = data['user'];
        final language = user != null && user['language'] != null ? user['language'] : 'en';
        await prefs.setString(_languageKey, language);

        try {
          await FCMService().sendTokenToBackend();
        } catch (e) {
          print('⚠️ Failed to send FCM token after registration: $e');
        }

        return {
          'success': true,
          'message': 'Registration successful',
          'user': data['user'],
        };
      } else {
        String errorMessage = data['detail'] ?? data['message'] ?? 'Registration failed';
        if (response.statusCode == 400) {
          errorMessage = data['detail'] ?? data['message'] ?? 'Invalid registration data';
        } else if (response.statusCode == 500) {
          errorMessage = data['detail'] ?? data['message'] ?? 'Server error. Please try again later';
        }
        
        return {
          'success': false,
          'message': errorMessage,
        };
      }
    } catch (e) {
      print('❌ Registration error: $e');
      String errorMessage = 'Network error. Please check your connection and try again';
      if (e.toString().contains('SocketException') || e.toString().contains('Failed host lookup')) {
        errorMessage = 'Cannot connect to server. Please check your internet connection';
      } else if (e.toString().contains('TimeoutException')) {
        errorMessage = 'Request timed out. Please try again';
      } else if (e.toString().contains('FormatException')) {
        errorMessage = 'Invalid server response. Please try again';
      }
      
      return {
        'success': false,
        'message': errorMessage,
      };
    }
  }

  // Logout user
  static Future<void> logout() async {
    try {
      await _storage.delete(key: _tokenKey);
      await _storage.delete(key: _userKey);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_isLoggedInKey, false);
      await prefs.remove(_emailKey);
      await prefs.remove(_languageKey);
    } catch (e) {
      // Handle error silently
    }
  }

  // Update language in database
  static Future<bool> updateLanguage(String languageCode) async {
    try {
      final token = await getToken();
      if (token == null) {
        return false;
      }

      final response = await http.put(
        Uri.parse('${config.ApiConfig.baseUrl}/api/auth/update-language'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'language': languageCode,
        }),
      );

      if (response.statusCode == 200) {
        // Save language to SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_languageKey, languageCode);
        
        // Update language in stored user data
        final userDataString = await _storage.read(key: _userKey);
        if (userDataString != null) {
          final userData = json.decode(userDataString);
          userData['language'] = languageCode;
          await _storage.write(key: _userKey, value: json.encode(userData));
        }
        
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Get authenticated headers for API calls
  static Future<Map<String, String>> getAuthHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Get user ID from stored user data
  static Future<int?> getUserId() async {
    try {
      final userJson = await _storage.read(key: _userKey);
      if (userJson != null) {
        final userData = jsonDecode(userJson);
        return userData['id'] as int?;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Validate email format
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Validate password strength
  static String? validatePassword(String password) {
    if (password.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    if (!RegExp(r'^(?=.*[a-zA-Z])(?=.*\d)').hasMatch(password)) {
      return 'Password must contain at least one letter and one number';
    }
    return null;
  }

  // Forgot password - request password reset
  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('${config.ApiConfig.baseUrl}/api/auth/forgot-password'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'email': email,
        }),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        return {
          'success': true,
          'message': data['message'] ?? 'Password reset email sent successfully',
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to send password reset email',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }
}
