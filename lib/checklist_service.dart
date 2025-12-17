import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config.dart' as config;
import 'auth_service.dart';

class ChecklistItem {
  final int id;
  final String section;
  final String item;
  final String country;
  final DateTime createdAt;
  final DateTime updatedAt;

  ChecklistItem({
    required this.id,
    required this.section,
    required this.item,
    required this.country,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      id: json['id'],
      section: json['section'],
      item: json['item'],
      country: json['country'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class ChecklistService {
  // Get all checklists, optionally filtered by country
  static Future<Map<String, dynamic>> getAllChecklists({String? country}) async {
    try {
      final token = await AuthService.getToken();
      String url = '${config.ApiConfig.baseUrl}/api/checklists/';
      
      if (country != null) {
        url += '?country=$country';
      }
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final checklists = data.map((item) => ChecklistItem.fromJson(item)).toList();
        
        return {
          'success': true,
          'checklists': checklists,
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to fetch checklists',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Get checklists by country (includes GLOBAL checklists)
  static Future<Map<String, dynamic>> getChecklistsByCountry(String country) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${config.ApiConfig.baseUrl}/api/checklists/country/$country'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final checklists = data.map((item) => ChecklistItem.fromJson(item)).toList();
        
        return {
          'success': true,
          'checklists': checklists,
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to fetch checklists for country',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Get checklists by section
  static Future<Map<String, dynamic>> getChecklistsBySection(String section, {String? country}) async {
    try {
      final token = await AuthService.getToken();
      String url = '${config.ApiConfig.baseUrl}/api/checklists/section/$section';
      
      if (country != null) {
        url += '?country=$country';
      }
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final checklists = data.map((item) => ChecklistItem.fromJson(item)).toList();
        
        return {
          'success': true,
          'checklists': checklists,
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to fetch checklists for section',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Get all unique sections
  static Future<Map<String, dynamic>> getAllSections({String? country}) async {
    try {
      final token = await AuthService.getToken();
      String url = '${config.ApiConfig.baseUrl}/api/checklists/sections/list';
      
      if (country != null) {
        url += '?country=$country';
      }
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'success': true,
          'sections': List<String>.from(data['sections'] ?? []),
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to fetch sections',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
      };
    }
  }

  // Get user's country from stored user data
  static Future<String?> getUserCountry() async {
    try {
      final userData = await AuthService.getUserData();
      return userData?['country'];
    } catch (e) {
      return null;
    }
  }

  // Get checklists with fallback logic (country-specific + GLOBAL)
  static Future<Map<String, dynamic>> getChecklistsWithFallback() async {
    try {
      // First try to get checklists by user's country (includes GLOBAL checklists)
      final userCountry = await getUserCountry();
      Map<String, dynamic> result;
      
      if (userCountry != null && userCountry.isNotEmpty) {
        result = await getChecklistsByCountry(userCountry);
        
        // If no checklists found for country, try GLOBAL checklists as fallback
        if (!result['success'] || (result['checklists'] as List).isEmpty) {
          result = await getAllChecklists(country: 'GLOBAL');
        }
      } else {
        // If no country is available, try GLOBAL checklists first, then all checklists
        result = await getAllChecklists(country: 'GLOBAL');
        if (!result['success'] || (result['checklists'] as List).isEmpty) {
          result = await getAllChecklists();
        }
      }

      return result;
    } catch (e) {
      return {
        'success': false,
        'message': 'Error loading checklists: $e',
      };
    }
  }

  // Get all unique sections from checklists (replaces sections table)
  static Future<Map<String, dynamic>> getAllSectionsFromChecklists({String? country}) async {
    try {
      final token = await AuthService.getToken();
      String url = '${config.ApiConfig.baseUrl}/api/checklists/sections/list';
      
      if (country != null) {
        url += '?country=$country';
      }
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'success': true,
          'sections': List<String>.from(data['sections'] ?? []),
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to fetch sections',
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
