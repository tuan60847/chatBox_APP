import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class MessageModel extends BaseModel {
  final String id;
  final String conversationId;
  final int? senderId;
  final MessageType? messageType;
  final String? content;
  final String? replyToId;
  final bool? isEdited;
  final DateTime? editedAt;
  final bool? isDeleted;
  final DateTime? deletedAt;

  const MessageModel({
    required this.id, required this.conversationId, this.senderId,
    this.messageType, this.content, this.replyToId, this.isEdited,
    this.editedAt, this.isDeleted, this.deletedAt,
    super.createdAt, super.updatedAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
        id: BaseModel.parseBigInt(json['id']) ?? '0',
        conversationId: BaseModel.parseBigInt(json['conversationId']) ?? '0',
        senderId: BaseModel.parseInt(json['senderId']),
        messageType: enumFromJson(MessageType.values, json['messageType']),
        content: BaseModel.parseString(json['content']),
        replyToId: BaseModel.parseBigInt(json['replyToId']),
        isEdited: BaseModel.parseBool(json['isEdited']),
        editedAt: BaseModel.parseDateTime(json['editedAt']),
        isDeleted: BaseModel.parseBool(json['isDeleted']),
        deletedAt: BaseModel.parseDateTime(json['deletedAt']),
        createdAt: BaseModel.parseDateTime(json['createdAt']),
        updatedAt: BaseModel.parseDateTime(json['updatedAt']),
      );

  @override
  Map<String, dynamic> toJson() => {
        'id': id, 'conversationId': conversationId, 'senderId': senderId,
        'messageType': messageType?.name, 'content': content,
        'replyToId': replyToId, 'isEdited': isEdited,
        'editedAt': editedAt?.toIso8601String(), 'isDeleted': isDeleted,
        'deletedAt': deletedAt?.toIso8601String(), ...baseToJson(),
      };
}
