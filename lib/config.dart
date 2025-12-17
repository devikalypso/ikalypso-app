import 'constants/api_constants.dart';

class ApiConfig {
  // Use centralized base URL
  static const String baseUrl = ApiConstants.baseUrl;
  
  // API endpoints - built from base URL
  static const String imageUploadEndpoint = '$baseUrl/api/upload/image';
  static const String videoUploadEndpoint = '$baseUrl/api/upload/video';
  static const String videoAnalysisAsyncEndpoint = '$baseUrl/api/analyze/video-async';
  static const String healthCheckEndpoint = '$baseUrl/api/health';
  
  // Analysis workflow endpoints
  static const String sectionsEndpoint = '$baseUrl/api/sections';
  static const String analyzeEndpoint = '$baseUrl/api/analyze';
  static const String analysisHistoryEndpoint = '$baseUrl/api/analysis/history';
  
  // File serving endpoints
  static String getFileUrl(String filename) => '$baseUrl/uploads/$filename';
}
