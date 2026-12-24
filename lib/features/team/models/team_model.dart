import '../../../../core/models/base_model.dart';

class TeamModel extends BaseModel {
  final int id;
  final String name;
  final String? description;
  final String? avatar;
  final int ownerId;

  const TeamModel({
    required this.id,
    required this.name,
    this.description,
    this.avatar,
    required this.ownerId,
    super.createdAt,
    super.updatedAt,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) => TeamModel(
        id: BaseModel.parseInt(json['id']) ?? 0,
        name: json['name']?.toString() ?? '',
        description: BaseModel.parseString(json['description']),
        avatar: BaseModel.parseString(json['avatar']),
        ownerId: BaseModel.parseInt(json['ownerId']) ?? 0,
        createdAt: BaseModel.parseDateTime(json['createdAt']),
        updatedAt: BaseModel.parseDateTime(json['updatedAt']),
      );

  @override
  Map<String, dynamic> toJson() => {
        'id': id, 'name': name, 'description': description,
        'avatar': avatar, 'ownerId': ownerId, ...baseToJson(),
      };
}
