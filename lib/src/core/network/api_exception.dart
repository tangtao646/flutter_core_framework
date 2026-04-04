class ApiException implements Exception {
  final int? statusCode;
  final String message;
  final String? code;

  ApiException({
    this.statusCode,
    required this.message,
    this.code,
  });

  @override
  String toString() {
    return 'ApiException{statusCode: $statusCode, message: $message, code: $code}';
  }
}
