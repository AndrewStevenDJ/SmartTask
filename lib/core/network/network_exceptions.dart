import 'package:dio/dio.dart';

/// Custom exceptions for network operations
class NetworkException implements Exception {
  NetworkException(this.message);
  
  final String message;
  
  factory NetworkException.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(
          'Connection timed out. Check your internet connection.',
        );
      
      case DioExceptionType.badResponse:
        return NetworkException._handleStatusCode(
          dioError.response?.statusCode,
        );
      
      case DioExceptionType.cancel:
        return NetworkException('Request was cancelled');
      
      case DioExceptionType.connectionError:
        return NetworkException(
          'No internet connection. Please connect and try again.',
        );
      
      case DioExceptionType.badCertificate:
        return NetworkException('Certificate error');
      
      case DioExceptionType.unknown:
        return NetworkException('Unexpected error occurred');
    }
  }
  
  factory NetworkException._handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return NetworkException(
          'Invalid request. Please check your input.',
        );
      case 401:
        return NetworkException('Unauthorized. Please log in again.');
      case 404:
        return NetworkException('Resource not found.');
      case 500:
        return NetworkException('Server error. Please try again later.');
      default:
        return NetworkException('Error: HTTP $statusCode');
    }
  }
  
  @override
  String toString() => message;
}
