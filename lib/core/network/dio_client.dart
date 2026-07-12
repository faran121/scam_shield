import 'package:dio/dio.dart';

class DioClient {
  DioClient({String? baseUrl})
    : dio = Dio(
        BaseOptions(
          baseUrl: baseUrl ?? '',
          connectTimeout: const Duration(seconds: 12),
          receiveTimeout: const Duration(seconds: 24),
          sendTimeout: const Duration(seconds: 12),
          headers: const {'content-type': 'application/json'},
        ),
      );

  final Dio dio;
}
