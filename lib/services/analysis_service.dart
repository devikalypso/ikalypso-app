import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';

class AnalysisService {
  static Future<Map<String, dynamic>> getAnalysisHistory({int limit = 50, int? userId}) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.analysisHistoryEndpoint),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'user_id': userId,
          'limit': limit,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load analysis history: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading analysis history: $e');
    }
  }

  static Future<Map<String, dynamic>> getAnalysisDetails(int analysisId) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/api/analysis/history/item'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'analysis_id': analysisId,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load analysis details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading analysis details: $e');
    }
  }

  static String getImageUrl(String filename) {
    return ApiConfig.getFileUrl(filename);
  }

  static String formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays == 0) {
        if (difference.inHours == 0) {
          if (difference.inMinutes == 0) {
            return 'Just now';
          }
          return '${difference.inMinutes}m ago';
        }
        return '${difference.inHours}h ago';
      } else if (difference.inDays == 1) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}d ago';
      } else {
        return '${date.day}/${date.month}/${date.year}';
      }
    } catch (e) {
      return 'Unknown date';
    }
  }

  static String getResultIcon(String result) {
    switch (result.toUpperCase()) {
      case 'PASS':
        return '✓';
      case 'FAIL':
        return '✗';
      default:
        return '?';
    }
  }

  static String getResultColor(String result) {
    switch (result.toUpperCase()) {
      case 'PASS':
        return '#27AE60';
      case 'FAIL':
        return '#E74C3C';
      default:
        return '#6C757D';
    }
  }
}
