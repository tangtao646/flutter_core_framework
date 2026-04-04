import 'package:dio/dio.dart';
import 'api_exception.dart';

/// Executes a Retrofit network call and safely captures [DioException],
/// converting it into a standardized [ApiException] when appropriate.
///
/// This provides a clean interface for upper layers to catch a unified
/// exception class instead of wrestling with Dio properties.
/// 
/// Example:
/// ```dart
/// final result = await safeApiCall(() => myApi.fetchData());
/// ```
Future<T> safeApiCall<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    if (e.error is ApiException) {
      throw e.error as ApiException;
    }
    
    // Extract base URL / connection info if needed for generic tracing
    final message = _extractErrorMessage(e);
    
    throw ApiException(
      message: message,
      statusCode: e.response?.statusCode,
    );
  } catch (e) {
    throw ApiException(
      message: e.toString(),
      statusCode: -1,
    );
  }
}

String _extractErrorMessage(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return 'Connection timed out';
    case DioExceptionType.badCertificate:
      return 'Bad certificate';
    case DioExceptionType.badResponse:
      return 'Server error (status: ${exception.response?.statusCode})';
    case DioExceptionType.cancel:
      return 'Request was cancelled';
    case DioExceptionType.connectionError:
      return 'Failed to connect to the server';
    case DioExceptionType.unknown:
      if (exception.error != null) {
        return exception.error.toString();
      }
      return 'An unknown network error occurred';
  }
}
