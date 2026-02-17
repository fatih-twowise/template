import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException({required this.message, this.statusCode});

  factory NetworkException.fromDioError(DioException error) {
    String message;
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        message = 'Connection Timeout';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Receive Timeout';
        break;
      case DioExceptionType.sendTimeout:
        message = 'Send timeout.';
        break;
      case DioExceptionType.connectionError:
        message = 'Please check your internet connection.';
        break;
      case DioExceptionType.badResponse:
        final dynamic data = error.response?.data;
        if (data is Map<String, dynamic> && data.containsKey('message')) {
          message = data['message'].toString();
        } else {
          message = 'A server error occurred.';
        }
        break;
      case DioExceptionType.badCertificate:
        message = 'Bad certificate';
        break;
      case DioExceptionType.cancel:
        message = 'Cancel';
        break;
      case DioExceptionType.unknown:
        message = 'Unknown';
        break;
    }
    return NetworkException(
      message: message,
      statusCode: error.response?.statusCode,
    );
  }

  @override
  String toString() => 'NetworkException: $message (Status: $statusCode)';
}

class NoNetworkConnectionException implements Exception {
  final String message;

  NoNetworkConnectionException({this.message = 'No Internet Connection'});

  @override
  String toString() => 'NoNetworkConnectionException: $message';
}
