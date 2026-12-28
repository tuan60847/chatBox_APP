/// Dữ liệu hiển thị một tin nhắn.
class ChatMessageItem {
  final String id;
  final String senderName;
  final String content;
  final DateTime sentAt;
  final bool isMine;
  final bool isRead;

  const ChatMessageItem({
    required this.id,
    required this.senderName,
    required this.content,
    required this.sentAt,
    this.isMine = false,
    this.isRead = false,
  });
}
