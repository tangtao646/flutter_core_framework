import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:logger/logger.dart';
import 'error_interceptor.dart';
import '../config/env.dart';

part 'dio_provider.g.dart';

final _logger = Logger();

@riverpod
Dio dio(Ref ref) {
  final env = ref.watch(envProvider);
  
  final dio = Dio(
    BaseOptions(
      baseUrl: env.baseUrl,
      connectTimeout: Duration(milliseconds: env.connectTimeoutMs),
      receiveTimeout: Duration(milliseconds: env.receiveTimeoutMs),
      contentType: 'application/json',
    ),
  );

  dio.interceptors.addAll([
    LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => _logger.d(obj),
    ),
    ErrorInterceptor(),
  ]);

  return dio;
}
