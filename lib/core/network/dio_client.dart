import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

class DioClient {
  final Dio dio;

  DioClient._(this.dio);

  factory DioClient() {
    final options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Accept': 'application/json', 'User-Agent': 'FlutterApp/1.0.0'},
    );

    final dio = Dio(options);
    // Aqui você pode adicionar interceptors (logging, auth, etc).
    return DioClient._(dio);
  }
}
