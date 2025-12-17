class ApiConstants {
  // Base API URL - Production API endpoint
  // static const String baseUrl = 'https://api.ikalypso.com';
  static const String baseUrl = 'http://192.168.1.54:8000';
  
  // POST endpoints that use user_id parameter
  static const String analyzeWithUserIdEndpoint = '$baseUrl/api/analyze-with-user-id';
  static const String analysisHistoryEndpoint = '$baseUrl/api/analysis/history';
  static const String analysisItemEndpoint = '$baseUrl/api/analysis/history/item';
  static const String recentActivityEndpoint = '$baseUrl/api/analysis/recent_activity';
  
  // Reports endpoint
  static const String generateReportEndpoint = '$baseUrl/api/reports/generate';
}
