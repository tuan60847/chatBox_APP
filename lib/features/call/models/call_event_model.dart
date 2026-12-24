import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class CallEventModel {
  final String id;
  final String callId;
  final int? actorId;
  final CallEventType eventType;
  final String? metadata;
  final DateTime? createdAt;

  const CallEventModel({
    required this.id, required this.callId, this.actorId,
    required this.eventType, this.metadata, this.createdAt,
  });

  factory CallEventModel.fromJson(Map<String, dynamic> json) =>
      CallEventModel(
        id: BaseModel.parseBigInt(json['id']) ?? '0',
        callId: BaseModel.parseBigInt(json['callId']) ?? '0',
        actorId: BaseModel.parseInt(json['actorId']),
        eventType: enumFromJson(CallEventType.values, json['eventType']) ??
            CallEventType.CALL_STARTED,
        metadata: BaseModel.parseString(json['metadata']),
        createdAt: BaseModel.parseDateTime(json['createdAt']),
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'callId': callId, 'actorId': actorId,
        'eventType': eventType.name, 'metadata': metadata,
        'createdAt': createdAt?.toIso8601String(),
      };
}
