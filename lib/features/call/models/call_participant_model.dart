import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class CallParticipantModel {
  final String callId;
  final int userId;
  final ParticipantStatus? status;
  final DateTime? invitedAt;
  final DateTime? answeredAt;
  final DateTime? joinedAt;
  final DateTime? leftAt;

  const CallParticipantModel({
    required this.callId, required this.userId, this.status,
    this.invitedAt, this.answeredAt, this.joinedAt, this.leftAt,
  });

  factory CallParticipantModel.fromJson(Map<String, dynamic> json) =>
      CallParticipantModel(
        callId: BaseModel.parseBigInt(json['callId']) ?? '0',
        userId: BaseModel.parseInt(json['userId']) ?? 0,
        status: enumFromJson(ParticipantStatus.values, json['status']),
        invitedAt: BaseModel.parseDateTime(json['invitedAt']),
        answeredAt: BaseModel.parseDateTime(json['answeredAt']),
        joinedAt: BaseModel.parseDateTime(json['joinedAt']),
        leftAt: BaseModel.parseDateTime(json['leftAt']),
      );

  Map<String, dynamic> toJson() => {
        'callId': callId, 'userId': userId, 'status': status?.name,
        'invitedAt': invitedAt?.toIso8601String(),
        'answeredAt': answeredAt?.toIso8601String(),
        'joinedAt': joinedAt?.toIso8601String(),
        'leftAt': leftAt?.toIso8601String(),
      };
}
