class AppConfig {
  AppConfig._();

  static const String authBaseUrl = 'https://app.cortify.ai';
  static const String analysisBaseUrl =
      'http://t4440o84sc4c8c0w8wg4ossk.5.161.237.174.sslip.io';

  // Deep link: cortify://auth/callback?token=<one-time-token>
  static const String callbackScheme = 'cortify';
  static const String callbackUrl = 'cortify://auth/callback';

  static String get loginUrl =>
      '$authBaseUrl/login?from=mobile&redirect_uri=${Uri.encodeComponent(callbackUrl)}';
}
