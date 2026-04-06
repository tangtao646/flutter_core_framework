import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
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
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true, // 如果打印太长，可以开启压缩
      maxWidth: 90, // 设置边框宽度
    ),
    ErrorInterceptor(),
  ]);

  return dio;
}
