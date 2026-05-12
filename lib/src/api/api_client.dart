import 'package:dio/dio.dart';

import '../../main.dart';

class ApiClient {
  ApiClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    dio.interceptors.add(alice.getDioInterceptor());

    dio.interceptors.addAll([
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Example: add auth header if needed
          // options.headers['Authorization'] = 'Bearer TOKEN';
          return handler.next(options);
        },
      ),
    ]);
  }

  static final ApiClient _instance = ApiClient._internal();
  late final Dio dio;
  static Dio get instance => _instance.dio;
}
