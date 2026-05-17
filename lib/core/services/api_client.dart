import 'package:dio/dio.dart';
import '../utils/secure_storage.dart';

class ApiClient {
  ApiClient._();
  static final ApiClient instance = ApiClient._();

  static const String _webBaseUrl = 'https://app.cortify.ai';
  static const String _analysisBaseUrl =
      'http://t4440o84sc4c8c0w8wg4ossk.5.161.237.174.sslip.io';

  late final Dio _webDio = _buildDio(_webBaseUrl);
  late final Dio _analysisDio = _buildDio(_analysisBaseUrl);

  Dio get web => _webDio;
  Dio get analysis => _analysisDio;

  Dio _buildDio(String baseUrl) {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await SecureStorage.instance.getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          final refreshed = await _tryRefresh();
          if (refreshed) {
            final token = await SecureStorage.instance.getAccessToken();
            error.requestOptions.headers['Authorization'] = 'Bearer $token';
            final retry = await dio.fetch(error.requestOptions);
            return handler.resolve(retry);
          }
        }
        handler.next(error);
      },
    ));

    return dio;
  }

  Future<bool> _tryRefresh() async {
    try {
      final refreshToken = await SecureStorage.instance.getRefreshToken();
      if (refreshToken == null) return false;

      final response = await Dio().post(
        '$_webBaseUrl/api/desktop/v1/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      final session = response.data['data']['session'];
      await SecureStorage.instance.saveSession(
        accessToken: session['access_token'],
        refreshToken: session['refresh_token'],
        userId: response.data['data']['user']['id'],
        email: response.data['data']['user']['email'],
        fullName: response.data['data']['user']['fullName'] ?? '',
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
