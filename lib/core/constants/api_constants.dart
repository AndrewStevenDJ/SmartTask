/// API constants for the Smart Task Manager application.
class ApiConstants {
  ApiConstants._();

  /// Base URL for the API
  /// Using JSONPlaceholder for testing
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  /// API endpoints
  static const String tasks = '/todos';
  
  /// Get task by ID endpoint
  static String taskById(String id) => '/todos/$id';

  /// Timeout duration for API requests
  static const Duration connectionTimeout = Duration(seconds: 5);
  static const Duration receiveTimeout = Duration(seconds: 3);
}
