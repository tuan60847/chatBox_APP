import 'package:chatappmobile/core/network/retrofit_client.dart';
import 'package:chatappmobile/core/providers/providers.dart';
import 'package:chatappmobile/features/auth/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthException implements Exception {
  final String code;

  const AuthException(this.code);
}

/// null = chưa đăng nhập.
final authControllerProvider =
    AsyncNotifierProvider<AuthController, UserModel?>(AuthController.new);

class AuthController extends AsyncNotifier<UserModel?> {
  @override
  Future<UserModel?> build() async {
    RetrofitClient().onUnauthorized = () => state = const AsyncData(null);

    final storage = ref.read(tokenStorageProvider);
    final token = await storage.getAccessToken();
    if (token == null || token.isEmpty) return null;

    try {
      return await ref.read(authApiProvider).getProfile();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return null;
      rethrow;
    }
  }

  Future<void> login(String username, String password) async {
    final api = ref.read(authApiProvider);
    final storage = ref.read(tokenStorageProvider);

    final result = await api.login(username: username, password: password);
    final token = result.accessToken;
    if (token == null || token.isEmpty) {
      throw const AuthException('missingAccessToken');
    }
    await storage.saveAccessToken(token);
    state = AsyncData(await api.getProfile());
  }

  Future<void> register({
    required String username,
    required String fullName,
    required String password,
  }) async {
    await ref
        .read(authApiProvider)
        .register(username: username, fullName: fullName, password: password);
    await login(username, password);
  }

  Future<void> logout() async {
    await ref.read(tokenStorageProvider).deleteAccessToken();
    state = const AsyncData(null);
  }

  Future<void> loginDemo() async {
    state = const AsyncLoading();

    state = AsyncData(
      UserModel(id: 3, username: 'Admin', fullName: 'Admin User'),
    );
  }
}
