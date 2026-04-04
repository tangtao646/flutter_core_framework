import 'package:dio/dio.dart';
import 'api_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message = 'Unknown error occurred';
    int? statusCode = err.response?.statusCode;
    String? code;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Connection timeout';
        break;
      case DioExceptionType.badResponse:
        final responseData = err.response?.data;
        if (responseData is Map<String, dynamic>) {
          message = responseData['message'] ?? 'Bad response from server';
          code = responseData['code']?.toString();
        } else {
          message = 'Received invalid response status: $statusCode';
        }
        break;
      case DioExceptionType.cancel:
        message = 'Request cancelled';
        break;
      case DioExceptionType.connectionError:
        message = 'Failed to connect to network. Please check your internet connection.';
        break;
      default:
        message = err.message ?? 'Unknown error';
        break;
    }

    final apiException = ApiException(
      statusCode: statusCode,
      message: message,
      code: code,
    );
    
    // Forward the modified exception
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: apiException,
        message: message,
      ),
    );
  }
}
