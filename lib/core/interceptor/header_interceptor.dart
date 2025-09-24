// header_interceptor.dart
import 'package:dio/dio.dart';
import 'package:countries_todo_app/data/local_data_storage.dart';

class ApiHeaderInterceptor extends Interceptor {
  final Dio dio;
  final SecureStorage secureStorage;
  final String? rapidApiKey;
  final String? rapidApiHost;

  ApiHeaderInterceptor({
    required this.dio,
    required this.secureStorage,
    this.rapidApiKey,
    this.rapidApiHost,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // RapidAPI headers
    if (rapidApiKey != null) {
      options.headers['x-rapidapi-key'] = rapidApiKey;
    }
    if (rapidApiHost != null) {
      options.headers['x-rapidapi-host'] = rapidApiHost;
    }

    // Auth token from wrapper
    final token = await secureStorage
        .getUserApiKey(); // or getAuthToken() if you add one
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    super.onRequest(options, handler);
  }
}
