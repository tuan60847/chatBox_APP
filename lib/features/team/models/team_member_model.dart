import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class TeamMemberModel {
  final int teamId;
  final int userId;
  final TeamRole? role;
  final DateTime? joinedAt;

  const TeamMemberModel({
    required this.teamId, required this.userId, this.role, this.joinedAt,
  });

  factory TeamMemberModel.fromJson(Map<String, dynamic> json) =>
      TeamMemberModel(
        teamId: BaseModel.parseInt(json['teamId']) ?? 0,
        userId: BaseModel.parseInt(json['userId']) ?? 0,
        role: enumFromJson(TeamRole.values, json['role']),
        joinedAt: BaseModel.parseDateTime(json['joinedAt']),
      );

  Map<String, dynamic> toJson() => {
        'teamId': teamId, 'userId': userId, 'role': role?.name,
        'joinedAt': joinedAt?.toIso8601String(),
      };
}
