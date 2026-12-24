import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class CallModel extends BaseModel {
  final String id;
  final String conversationId;
  final int callerId;
  final CallType type;
  final CallStatus? status;
  final CallProvider? provider;
  final String roomKey;
  final String? providerRoomId;
  final DateTime? startedAt;
  final DateTime? answeredAt;
  final DateTime? endedAt;
  final int? durationSeconds;

  const CallModel({
    required this.id, required this.conversationId, required this.callerId,
    required this.type, this.status, this.provider, required this.roomKey,
    this.providerRoomId, this.startedAt, this.answeredAt, this.endedAt,
    this.durationSeconds, super.createdAt, super.updatedAt,
  });

  factory CallModel.fromJson(Map<String, dynamic> json) => CallModel(
        id: BaseModel.parseBigInt(json['id']) ?? '0',
        conversationId: BaseModel.parseBigInt(json['conversationId']) ?? '0',
        callerId: BaseModel.parseInt(json['callerId']) ?? 0,
        type: enumFromJson(CallType.values, json['type']) ?? CallType.AUDIO,
        status: enumFromJson(CallStatus.values, json['status']),
        provider: enumFromJson(CallProvider.values, json['provider']),
        roomKey: json['roomKey']?.toString() ?? '',
        providerRoomId: BaseModel.parseString(json['providerRoomId']),
        startedAt: BaseModel.parseDateTime(json['startedAt']),
        answeredAt: BaseModel.parseDateTime(json['answeredAt']),
        endedAt: BaseModel.parseDateTime(json['endedAt']),
        durationSeconds: BaseModel.parseInt(json['durationSeconds']),
        createdAt: BaseModel.parseDateTime(json['createdAt']),
        updatedAt: BaseModel.parseDateTime(json['updatedAt']),
      );

  @override
  Map<String, dynamic> toJson() => {
        'id': id, 'conversationId': conversationId, 'callerId': callerId,
        'type': type.name, 'status': status?.name, 'provider': provider?.name,
        'roomKey': roomKey, 'providerRoomId': providerRoomId,
        'startedAt': startedAt?.toIso8601String(),
        'answeredAt': answeredAt?.toIso8601String(),
        'endedAt': endedAt?.toIso8601String(),
        'durationSeconds': durationSeconds, ...baseToJson(),
      };
}
