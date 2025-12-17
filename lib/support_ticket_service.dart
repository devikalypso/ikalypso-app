import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config.dart' as config;
import 'auth_service.dart';

class SupportTicket {
  final int id;
  final String subject;
  final String message;
  final String status;
  final String? resolution;
  final DateTime createdAt;
  final DateTime updatedAt;

  SupportTicket({
    required this.id,
    required this.subject,
    required this.message,
    required this.status,
    this.resolution,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SupportTicket.fromJson(Map<String, dynamic> json) {
    return SupportTicket(
      id: json['id'],
      subject: json['subject'],
      message: json['message'],
      status: json['status'],
      resolution: json['resolution'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class SupportTicketService {
  // Create a new support ticket
  static Future<Map<String, dynamic>> createTicket({
    required String subject,
    required String message,
  }) async {
    try {
      final token = await AuthService.getToken();
      
      if (token == null) {
        return {
          'success': false,
          'message': 'Authentication required',
        };
      }

      final response = await http.post(
        Uri.parse('${config.ApiConfig.baseUrl}/api/support/tickets'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'subject': subject,
          'message': message,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'success': true,
          'message': 'Support ticket created successfully',
          'ticket': SupportTicket.fromJson(data),
        };
      } else if (response.statusCode == 401) {
        return {
          'success': false,
          'message': 'Authentication failed. Please log in again.',
        };
      } else if (response.statusCode == 422) {
        return {
          'success': false,
          'message': 'Invalid data provided. Please check your input.',
        };
      } else {
        final errorData = json.decode(response.body);
        return {
          'success': false,
          'message': errorData['detail'] ?? 'Failed to create support ticket (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Get all support tickets for the current user
  static Future<Map<String, dynamic>> getUserTickets() async {
    try {
      final token = await AuthService.getToken();
      
      if (token == null) {
        return {
          'success': false,
          'message': 'Authentication required',
        };
      }

      final response = await http.get(
        Uri.parse('${config.ApiConfig.baseUrl}/api/support/tickets'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final tickets = (data['tickets'] as List)
            .map((ticket) => SupportTicket.fromJson(ticket))
            .toList();
        
        return {
          'success': true,
          'tickets': tickets,
          'total': data['total'],
        };
      } else if (response.statusCode == 401) {
        return {
          'success': false,
          'message': 'Authentication failed. Please log in again.',
        };
      } else {
        final errorData = json.decode(response.body);
        return {
          'success': false,
          'message': errorData['detail'] ?? 'Failed to fetch support tickets (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Get a specific support ticket by ID
  static Future<Map<String, dynamic>> getTicket(int ticketId) async {
    try {
      final token = await AuthService.getToken();
      
      if (token == null) {
        return {
          'success': false,
          'message': 'Authentication required',
        };
      }

      final response = await http.get(
        Uri.parse('${config.ApiConfig.baseUrl}/api/support/tickets/$ticketId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'success': true,
          'ticket': SupportTicket.fromJson(data),
        };
      } else if (response.statusCode == 404) {
        return {
          'success': false,
          'message': 'Support ticket not found',
        };
      } else {
        final errorData = json.decode(response.body);
        return {
          'success': false,
          'message': errorData['detail'] ?? 'Failed to fetch support ticket',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Helper method to format time difference
  static String formatTimeDifference(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years year${years == 1 ? '' : 's'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months == 1 ? '' : 's'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  // Helper method to get status color
  static String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return '#FFC107'; // Yellow
      case 'in_progress':
        return '#17A2B8'; // Blue
      case 'resolved':
        return '#28A745'; // Green
      case 'closed':
        return '#6C757D'; // Gray
      default:
        return '#6C757D'; // Gray
    }
  }

  // Helper method to get status display name
  static String getStatusDisplayName(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return 'Open';
      case 'in_progress':
        return 'In Progress';
      case 'resolved':
        return 'Resolved';
      case 'closed':
        return 'Closed';
      default:
        return status;
    }
  }
}
