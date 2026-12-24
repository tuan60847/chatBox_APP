import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class ConversationMemberModel {
  final String conversationId;
  final int userId;
  final ConversationRole? role;
  final DateTime? joinedAt;
  final DateTime? lastReadAt;
  final bool? isMuted;
  final bool? isArchived;

  const ConversationMemberModel({
    required this.conversationId, required this.userId, this.role,
    this.joinedAt, this.lastReadAt, this.isMuted, this.isArchived,
  });

  factory ConversationMemberModel.fromJson(Map<String, dynamic> json) =>
      ConversationMemberModel(
        conversationId: BaseModel.parseBigInt(json['conversationId']) ?? '0',
        userId: BaseModel.parseInt(json['userId']) ?? 0,
        role: enumFromJson(ConversationRole.values, json['role']),
        joinedAt: BaseModel.parseDateTime(json['joinedAt']),
        lastReadAt: BaseModel.parseDateTime(json['lastReadAt']),
        isMuted: BaseModel.parseBool(json['isMuted']),
        isArchived: BaseModel.parseBool(json['isArchived']),
      );

  Map<String, dynamic> toJson() => {
        'conversationId': conversationId, 'userId': userId,
        'role': role?.name, 'joinedAt': joinedAt?.toIso8601String(),
        'lastReadAt': lastReadAt?.toIso8601String(),
        'isMuted': isMuted, 'isArchived': isArchived,
      };
}
