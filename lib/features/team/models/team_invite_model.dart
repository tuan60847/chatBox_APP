import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class TeamInviteModel {
  final String id;
  final int teamId;
  final int inviterId;
  final int? inviteeUserId;
  final String? inviteeUsername;
  final String? tokenHash;
  final TeamInviteStatus? status;
  final DateTime? expiresAt;
  final DateTime? acceptedAt;
  final DateTime? createdAt;

  const TeamInviteModel({
    required this.id, required this.teamId, required this.inviterId,
    this.inviteeUserId, this.inviteeUsername, this.tokenHash, this.status,
    this.expiresAt, this.acceptedAt, this.createdAt,
  });

  factory TeamInviteModel.fromJson(Map<String, dynamic> json) =>
      TeamInviteModel(
        id: BaseModel.parseBigInt(json['id']) ?? '0',
        teamId: BaseModel.parseInt(json['teamId']) ?? 0,
        inviterId: BaseModel.parseInt(json['inviterId']) ?? 0,
        inviteeUserId: BaseModel.parseInt(json['inviteeUserId']),
        inviteeUsername: BaseModel.parseString(json['inviteeUsername']),
        tokenHash: BaseModel.parseString(json['tokenHash']),
        status: enumFromJson(TeamInviteStatus.values, json['status']),
        expiresAt: BaseModel.parseDateTime(json['expiresAt']),
        acceptedAt: BaseModel.parseDateTime(json['acceptedAt']),
        createdAt: BaseModel.parseDateTime(json['createdAt']),
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'teamId': teamId, 'inviterId': inviterId,
        'inviteeUserId': inviteeUserId, 'inviteeUsername': inviteeUsername,
        'tokenHash': tokenHash, 'status': status?.name,
        'expiresAt': expiresAt?.toIso8601String(),
        'acceptedAt': acceptedAt?.toIso8601String(),
        'createdAt': createdAt?.toIso8601String(),
      };
}
