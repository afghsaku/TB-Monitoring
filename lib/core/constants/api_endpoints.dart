class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://dash.tb.afghs-aku.pk/api/';

  // Auth endpoints
  static const String login = 'login';
  static const String logout = 'logout';
  static const String refreshToken = 'refresh-token';
  static const String userProfile = 'auth/me';
 //stocks
  static const String addStock = 'stock-entries/sync';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
