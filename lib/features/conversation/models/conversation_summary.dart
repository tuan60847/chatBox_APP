import '../../../core/models/chat_enums.dart';

/// Dữ liệu hiển thị một cuộc trò chuyện (danh sách, header chat, thông tin nhóm).
class ConversationSummary {
  final String id;
  final ConversationType type;
  final String name;
  final String lastMessage;
  final DateTime? lastMessageAt;
  final int unreadCount;
  final bool isOnline;
  final bool isMuted;
  final List<int> memberIds;

  const ConversationSummary({
    required this.id,
    required this.type,
    required this.name,
    this.lastMessage = '',
    this.lastMessageAt,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isMuted = false,
    this.memberIds = const [],
  });

  bool get isGroup => type != ConversationType.PRIVATE;

  ConversationSummary copyWith({
    String? lastMessage,
    DateTime? lastMessageAt,
    int? unreadCount,
    bool? isMuted,
  }) => ConversationSummary(
    id: id,
    type: type,
    name: name,
    lastMessage: lastMessage ?? this.lastMessage,
    lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    unreadCount: unreadCount ?? this.unreadCount,
    isOnline: isOnline,
    isMuted: isMuted ?? this.isMuted,
    memberIds: memberIds,
  );
}
