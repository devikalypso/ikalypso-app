import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'dart:convert';
import 'firebase_options.dart';
import 'constants/api_constants.dart';
import 'auth_service.dart';
import 'login_page.dart';
import 'navigation_service.dart';

class FCMService {
  static final FCMService _instance = FCMService._internal();
  factory FCMService() => _instance;
  FCMService._internal();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  
  String? _fcmToken;
  StreamSubscription<RemoteMessage>? _messageSubscription;

  // Getter for FCM token
  String? get fcmToken => _fcmToken;

  Future<void> initialize() async {
    try {
      // Request permission for iOS
      NotificationSettings settings = await _fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        print('✅ User granted notification permission');
      } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
        print('⚠️ User granted provisional notification permission');
      } else {
        print('❌ User declined or has not accepted notification permission');
        return;
      }

      // Initialize local notifications for foreground
      await _initializeLocalNotifications();

      // Get FCM token
      _fcmToken = await _fcm.getToken();
      print('📱 FCM Token: $_fcmToken');

      // Send token to backend only if user is logged in
      if (_fcmToken != null) {
        final isLoggedIn = await AuthService.isLoggedIn();
        if (isLoggedIn) {
        await _sendTokenToBackend(_fcmToken!);
        } else {
          print('ℹ️ User not logged in, skipping FCM token send. Token will be sent after login.');
        }
      }

      // Listen for token refresh
      _fcm.onTokenRefresh.listen((token) async {
        _fcmToken = token;
        print('🔄 FCM Token refreshed: $token');
        // Only send if user is logged in
        final isLoggedIn = await AuthService.isLoggedIn();
        if (isLoggedIn) {
          await _sendTokenToBackend(token);
        } else {
          print('ℹ️ User not logged in, skipping FCM token send after refresh.');
        }
      });

      // Handle foreground messages
      _messageSubscription = FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print('📨 Foreground message: ${message.notification?.title}');
        _showLocalNotification(message);
      });

      // Handle background messages
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        print('📨 Message opened from background: ${message.notification?.title}');
        _handleMessageTap(message);
      });

      // Handle notification tap when app is opened from terminated state
      RemoteMessage? initialMessage = await _fcm.getInitialMessage();
      if (initialMessage != null) {
        print('📨 App opened from terminated state');
        _handleMessageTap(initialMessage);
      }
    } catch (e) {
      print('❌ Error initializing FCM: $e');
      // App will continue without FCM
    }
  }


  void _handleMessageTap(RemoteMessage message) {
    // Handle navigation based on notification data
    final data = message.data;
    print('📋 Handling notification tap with data: $data');
    
    // If it's an analysis complete notification, extract analysis_id
    if (data.containsKey('analysis_id')) {
      final analysisId = data['analysis_id'];
      print('🔍 Analysis ID: $analysisId');
      // TODO: Navigate to analysis details page
      // This will be handled by the calling widget
    }
  }

  void _handleDataPayload(String payload) {
    try {
      // Parse payload and navigate to appropriate screen
      print('📋 Handling notification data: $payload');
      // TODO: Implement navigation logic
    } catch (e) {
      print('❌ Error handling notification payload: $e');
    }
  }

  Future<void> _sendTokenToBackend(String token) async {
    try {
      // Check if user is logged in before attempting to send token
      final isLoggedIn = await AuthService.isLoggedIn();
      if (!isLoggedIn) {
        print('ℹ️ User not logged in, skipping FCM token send');
        return;
      }

      final authHeaders = await AuthService.getAuthHeaders();
      final tokenValue = await AuthService.getToken();
      
      if (tokenValue == null) {
        print('⚠️ No auth token available, skipping FCM token send');
        return;
      }

      print('📤 Sending FCM token to backend...');
      
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}/api/auth/fcm-token'),
        headers: {
          ...authHeaders,
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'fcm_token': token,
        }),
      );

      if (response.statusCode == 200) {
        print('✅ FCM token sent to backend successfully');
      } else {
        print('⚠️ Failed to send FCM token to backend: ${response.statusCode}');
        print('⚠️ Response body: ${response.body}');
        
        // If 401, the token is expired or invalid - log out the user
        if (response.statusCode == 401) {
          print('⚠️ Authentication failed. Token expired or invalid. Logging out user...');
          
          bool shouldLogout = false;
          
          // Parse response to check for "Invalid token" message
          try {
            if (response.body.isNotEmpty) {
              final errorData = jsonDecode(response.body);
              final errorDetail = errorData['detail']?.toString().toLowerCase() ?? '';
              
              if (errorDetail.contains('invalid token') || 
                  errorDetail.contains('unauthorized') ||
                  errorDetail.contains('authentication failed') ||
                  errorDetail.contains('token expired')) {
                shouldLogout = true;
              }
            } else {
              // Empty response but 401 status - still logout
              shouldLogout = true;
            }
          } catch (e) {
            print('⚠️ Error parsing error response: $e');
            // Still log out if we can't parse the response but got 401
            shouldLogout = true;
          }
          
          if (shouldLogout) {
            // Log out the user
            await AuthService.logout();
            
            // Show session expired dialog and navigate to login
            if (navigatorKey.currentContext != null) {
              showDialog(
                context: navigatorKey.currentContext!,
                barrierDismissible: false,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  title: const Text('Session Expired', style: TextStyle(fontWeight: FontWeight.w600)),
                  content: const Text('Your session has expired. Please login again.'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        // Navigate to login page
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => const LoginPage()),
                          (route) => false,
                        );
                      },
                      child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              );
            }
          }
        }
      }
    } catch (e) {
      print('❌ Error sending FCM token to backend: $e');
    }
  }

  String? get token => _fcmToken;

  // Public method to send FCM token to backend (can be called after login)
  Future<void> sendTokenToBackend() async {
    if (_fcmToken != null) {
      await _sendTokenToBackend(_fcmToken!);
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        print('📨 Local notification tapped: ${response.payload}');
      },
    );

    // Android: Create notification channel
    await _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
      const AndroidNotificationChannel(
        'high_importance_channel',
        'High Importance Notifications',
        description: 'This channel is used for important notifications.',
        importance: Importance.high,
      ),
    );
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;

    if (notification != null) {
      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription: 'This channel is used for important notifications.',
            importance: Importance.high,
            priority: Priority.high,
            showWhen: true,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: message.data.toString(),
      );
    }
  }

  void dispose() {
    _messageSubscription?.cancel();
  }
}

// Background message handler (must be top-level function)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('📨 Handling background message: ${message.notification?.title}');
  
  try {
    // Initialize Firebase if not already initialized
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    
    // Handle the background message
    // You can add local notification here if needed
    print('📨 Background message processed: ${message.data}');
  } catch (e) {
    print('❌ Error in background handler: $e');
  }
}
