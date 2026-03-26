enum Environment { staging, production }

class EnvConfig {
  final Environment env;
  final String baseUrl;
  final bool enableLogging;

  const EnvConfig._({
    required this.env,
    required this.baseUrl,
    required this.enableLogging,
  });

  static const staging = EnvConfig._(
    env: Environment.staging,
    baseUrl: 'https://backlabbaik.wizinoa.com',
    enableLogging: true,
  );

  static const production = EnvConfig._(
    env: Environment.production,
    baseUrl: 'https://backlabbaik.wizinoa.com',
    enableLogging: false,
  );

  bool get isDev => env == Environment.staging;
  bool get isProduction => env == Environment.production;
}
