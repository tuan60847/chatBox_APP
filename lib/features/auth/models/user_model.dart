import '../../../../core/models/base_model.dart';

class UserModel extends BaseModel {
  final int id;
  final String username;
  final String fullName;

  const UserModel({
    required this.id,
    required this.username,
    required this.fullName,
    super.createdAt,
    super.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: BaseModel.parseInt(json['id']) ?? 0,
    username: json['username']?.toString() ?? '',
    fullName: json['fullName']?.toString() ?? '',
    createdAt: BaseModel.parseDateTime(json['createdAt']),
    updatedAt: BaseModel.parseDateTime(json['updatedAt']),
  );

  @override
  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'fullName': fullName,
    ...baseToJson(),
  };
}
