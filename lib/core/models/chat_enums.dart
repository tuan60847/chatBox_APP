// ignore_for_file: constant_identifier_names
enum TeamRole { OWNER, ADMIN, MEMBER }

enum TeamInviteStatus { PENDING, ACCEPTED, REJECTED, EXPIRED, CANCELLED }

enum ConversationType { PRIVATE, GROUP, TEAM }

enum ConversationRole { ADMIN, MEMBER }

enum MessageType { TEXT, ATTACHMENT, SYSTEM }

enum AttachmentType { IMAGE, VIDEO, AUDIO, FILE }

enum CallType { AUDIO, VIDEO }

enum CallStatus { RINGING, ONGOING, ENDED, MISSED, REJECTED, CANCELLED }

enum CallProvider { WEBRTC, LIVEKIT, MEDIASOUP }

enum ParticipantStatus {
  INVITED,
  RINGING,
  ACCEPTED,
  DECLINED,
  JOINED,
  LEFT,
  MISSED,
}

enum CallEventType {
  CALL_STARTED,
  CALL_ACCEPTED,
  CALL_REJECTED,
  CALL_JOINED,
  CALL_LEFT,
  CALL_ENDED,
  CALL_MISSED,
  CALL_CANCELLED,
}

T? enumFromJson<T extends Enum>(List<T> values, dynamic value) {
  if (value == null) return null;
  for (final item in values) {
    if (item.name == value.toString()) return item;
  }
  return null;
}
