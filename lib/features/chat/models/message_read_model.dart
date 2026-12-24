import '../../../../core/models/base_model.dart';

class MessageReadModel {
  final String messageId;
  final int userId;
  final DateTime? readAt;

  const MessageReadModel({
    required this.messageId, required this.userId, this.readAt,
  });

  factory MessageReadModel.fromJson(Map<String, dynamic> json) =>
      MessageReadModel(
        messageId: BaseModel.parseBigInt(json['messageId']) ?? '0',
        userId: BaseModel.parseInt(json['userId']) ?? 0,
        readAt: BaseModel.parseDateTime(json['readAt']),
      );

  Map<String, dynamic> toJson() => {
        'messageId': messageId, 'userId': userId,
        'readAt': readAt?.toIso8601String(),
      };
}
