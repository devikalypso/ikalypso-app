import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config.dart' as config;
import 'auth_service.dart';

class SectionService {
  // Get sections by country (includes GLOBAL sections)
  static Future<Map<String, dynamic>> getSectionsByCountry(String country) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${config.ApiConfig.baseUrl}/api/checklists/sections/list?country=$country'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final sections = List<String>.from(data['sections'] ?? []);
        
        // Ensure we have sections (country-specific + GLOBAL)
        if (sections.isNotEmpty) {
          return {
            'success': true,
            'sections': sections,
          };
        } else {
          // If no sections found for country, try getting all sections as fallback
          return await getAllSections();
        }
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

  // Get all available sections (fallback)
  static Future<Map<String, dynamic>> getAllSections() async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${config.ApiConfig.baseUrl}/api/sections'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'success': true,
          'sections': data['sections']?.map((section) => section['name']).toList() ?? [],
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

  // Get GLOBAL sections only
  static Future<Map<String, dynamic>> getGlobalSections() async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${config.ApiConfig.baseUrl}/api/checklists/sections/list?country=GLOBAL'),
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
          'message': 'Failed to fetch GLOBAL sections',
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
}
