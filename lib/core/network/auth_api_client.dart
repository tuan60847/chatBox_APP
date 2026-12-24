import 'package:chatappmobile/features/auth/models/auth_response_model.dart';
import 'package:chatappmobile/features/auth/models/user_model.dart';
import 'package:dio/dio.dart';

/// Các hàm ở đây ném DioException ra ngoài để UI hiển thị đúng thông báo lỗi.
class AuthApiClient {
  AuthApiClient(this._dio);

  final Dio _dio;

  Future<AuthResponseModel> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      'auth/login',
      data: {'username': username, 'password': password},
    );
    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> register({
    required String username,
    required String fullName,
    required String password,
  }) async {
    await _dio.post(
      'auth/register',
      data: {'username': username, 'fullName': fullName, 'password': password},
    );
  }

  Future<UserModel> getProfile() async {
    final response = await _dio.get('auth/profile');
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }
}
