import 'user_model.dart';

class AuthResponseModel {
  final String? accessToken;
  final UserModel? user;

  const AuthResponseModel({this.accessToken, this.user});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      AuthResponseModel(
        accessToken: json['access_token']?.toString(),
        user: json['user'] is Map<String, dynamic>
            ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'access_token': accessToken,
        'user': user?.toJson(),
      };
}
