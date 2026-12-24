import 'package:chatappmobile/core/constants/http.dart';
import 'package:chatappmobile/core/storage/token_storage.dart';
import 'package:dio/dio.dart';

class RetrofitClient {
  static final RetrofitClient _instance = RetrofitClient._internal();

  factory RetrofitClient() => _instance;

  late final Dio _dio;

  /// Được gọi khi một request có token bị server trả 401.
  void Function()? onUnauthorized;

  RetrofitClient._internal() {
    final tokenStorage = TokenStorage();

    _dio = Dio(
      BaseOptions(
        baseUrl: HttpConfig.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        contentType: 'application/json',
        responseType: ResponseType.json,
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await tokenStorage.getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (e, handler) async {
          final hadToken = e.requestOptions.headers.containsKey(
            'Authorization',
          );
          final isLogin = e.requestOptions.path.contains('auth/login');
          if (e.response?.statusCode == 401 && hadToken && !isLogin) {
            await tokenStorage.deleteAccessToken();
            onUnauthorized?.call();
          }
          handler.next(e);
        },
      ),
    );
  }

  Dio get dio => _dio;

  // Dùng cho các request có upload file.
  static Options get uploadOptions => Options(
    sendTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  );
}
