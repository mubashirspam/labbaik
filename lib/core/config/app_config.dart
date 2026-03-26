import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'env.dart';

class Env {
  static const EnvConfig _config = EnvConfig.staging;
  
  static String get baseUrl => _config.baseUrl;
  static bool get enableLogging => _config.enableLogging;
  static bool get isDev => _config.isDev;
  static bool get isProduction => _config.isProduction;
}

final envConfigProvider = Provider<EnvConfig>((ref) {
  return EnvConfig.staging;
});
