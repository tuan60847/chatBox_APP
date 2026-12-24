import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class ConversationModel extends BaseModel {
  final String id;
  final ConversationType type;
  final String? name;
  final String? avatar;
  final int? teamId;
  final int createdBy;

  const ConversationModel({
    required this.id, required this.type, this.name, this.avatar,
    this.teamId, required this.createdBy, super.createdAt, super.updatedAt,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      ConversationModel(
        id: BaseModel.parseBigInt(json['id']) ?? '0',
        type: enumFromJson(ConversationType.values, json['type']) ??
            ConversationType.PRIVATE,
        name: BaseModel.parseString(json['name']),
        avatar: BaseModel.parseString(json['avatar']),
        teamId: BaseModel.parseInt(json['teamId']),
        createdBy: BaseModel.parseInt(json['createdBy']) ?? 0,
        createdAt: BaseModel.parseDateTime(json['createdAt']),
        updatedAt: BaseModel.parseDateTime(json['updatedAt']),
      );

  @override
  Map<String, dynamic> toJson() => {
        'id': id, 'type': type.name, 'name': name, 'avatar': avatar,
        'teamId': teamId, 'createdBy': createdBy, ...baseToJson(),
      };
}
