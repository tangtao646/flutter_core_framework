import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dio_provider.dart';

/// A utility to build type-safe Retrofit API clients.
///
/// Example usage in your application:
/// ```dart
/// @riverpod
/// MyRetrofitApi myRetrofitApi(Ref ref) {
///   return ApiClientBuilder.build(ref, MyRetrofitApi.new);
/// }
/// ```
/// 
/// ### Unit Testing Support
/// To test the upper layer application without making actual network requests,
/// you can mock the `dioProvider` using packages like `http_mock_adapter`:
/// 
/// ```dart
/// final mockDio = Dio();
/// final dioAdapter = DioAdapter(dio: mockDio);
/// 
/// final container = ProviderContainer(
///   overrides: [
///     dioProvider.overrideWith((ref) => mockDio),
///   ],
/// );
/// ```
class ApiClientBuilder {
  /// Builds a Retrofit API instance dynamically using the injected Dio instance.
  /// 
  /// The [factory] parameter should typically point to `YourRetrofitClient.new`.
  /// Provides an optional [customBaseUrl] override if you need an API endpoint 
  /// that differs from the default global environment base URL.
  static T build<T>(
    Ref ref,
    T Function(Dio dio, {String? baseUrl}) factory, {
    String? customBaseUrl,
  }) {
    final dio = ref.watch(dioProvider);
    return factory(dio, baseUrl: customBaseUrl);
  }
}
