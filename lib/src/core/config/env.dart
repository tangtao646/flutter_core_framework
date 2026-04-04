import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Environment {
  development,
  staging,
  production,
}

abstract class AppEnv {
  Environment get environment;
  String get baseUrl;
  int get connectTimeoutMs => 15000;
  int get receiveTimeoutMs => 15000;
}

class DevEnv extends AppEnv {
  @override
  Environment get environment => Environment.development;

  @override
  String get baseUrl => 'https://jsonplaceholder.typicode.com/';
}

/// Provider for the Environment config.
/// Must be overridden in ProviderScope during app initialization.
final envProvider = Provider<AppEnv>((ref) {
  return DevEnv(); // Default to DevEnv. In actual apps, consider putting a throw UnimplementedError and overriding it in main.dart
});
