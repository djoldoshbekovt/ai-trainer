// ignore_for_file: avoid_classes_with_only_static_members

abstract final class Config {
  static ENV get env => ENV.fromString(_env);
  static String get apiUrl => _apiHost;

  static const String appTitle = 'AI-Тренажер';
  static const int defaultStartPage = 1;
  static const int defaultPageSize = 20;

  static const String _env = String.fromEnvironment('ENV', defaultValue: 'development');
  static const String _apiHost = String.fromEnvironment('API_HOST', defaultValue: 'https://api.example.com');
  static const bool loggerEnabled = bool.fromEnvironment('LOGGER_ENABLED', defaultValue: true);
}

enum ENV {
  prod,
  dev,
  stage;

  factory ENV.fromString(String env) => switch (env.toLowerCase().trim()) {
        'production' => ENV.prod,
        'development' => ENV.dev,
        'staging' => ENV.stage,
        _ => ENV.dev,
      };

  bool get isProduction => this == prod;

  bool get isNotProduction => !isProduction;
}
