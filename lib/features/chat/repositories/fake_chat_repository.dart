import '../../../core/models/chat_enums.dart';
import '../../contacts/models/contact_item.dart';
import '../../conversation/models/conversation_summary.dart';
import '../models/chat_message_item.dart';
import 'chat_repository.dart';

/// Dữ liệu mẫu theo bản thiết kế, chỉ lưu trong bộ nhớ.
class FakeChatRepository implements ChatRepository {
  static const _contacts = [
    ContactItem(id: 1, fullName: 'Nguyễn Minh Anh', title: 'Trưởng nhóm Thiết kế', isOnline: true, isAdmin: true),
    ContactItem(id: 2, fullName: 'Trần Quốc Bảo', title: 'Kỹ sư Flutter', isOnline: true),
    ContactItem(id: 3, fullName: 'Lê Thu Hà', title: 'Quản lý Sản phẩm', isOnline: true),
    ContactItem(id: 4, fullName: 'Phạm Đức Huy', title: 'Backend Dev'),
    ContactItem(id: 5, fullName: 'Võ Ngọc Lan', title: 'QA Lead', isOnline: true),
  ];

  late final List<ConversationSummary> _conversations = [
    ConversationSummary(
      id: '1',
      type: ConversationType.GROUP,
      name: 'Nhóm Thiết kế UI/UX',
      lastMessage: 'Minh Anh: Mình vừa gửi bản Figma mới',
      lastMessageAt: _ago(minutes: 5),
      unreadCount: 3,
      isOnline: true,
      memberIds: const [1, 2, 3, 4, 5],
    ),
    ConversationSummary(
      id: '2',
      type: ConversationType.PRIVATE,
      name: 'Nguyễn Minh Anh',
      lastMessage: 'Chiều nay 2h họp review màn hình nhé',
      lastMessageAt: _ago(minutes: 20),
      unreadCount: 1,
      isOnline: true,
      memberIds: const [1],
    ),
    ConversationSummary(
      id: '3',
      type: ConversationType.PRIVATE,
      name: 'Lê Thu Hà',
      lastMessage: 'Cảm ơn Nam, nội dung tiếng Việt ổn lắm!',
      lastMessageAt: _ago(days: 1),
      isOnline: true,
      memberIds: const [3],
    ),
  ];

  final Map<String, List<ChatMessageItem>> _messages = {
    '1': [
      ChatMessageItem(id: 'm1', senderName: 'Lê Thu Hà', content: 'Mọi người nhớ chốt bộ màu xanh dương cho bản Flutter tuần này nhé.', sentAt: _ago(days: 1)),
      ChatMessageItem(id: 'm2', senderName: 'Nguyễn Minh Anh', content: 'Mình vừa cập nhật bản thiết kế 4 màn hình chính trên Figma rồi nha!', sentAt: _ago(minutes: 30)),
      ChatMessageItem(id: 'm3', senderName: 'Tôi', content: 'Tuyệt vời, mình đã kiểm tra hết copy tiếng Việt, đọc rất tự nhiên rồi đó.', sentAt: _ago(minutes: 20), isMine: true, isRead: true),
      ChatMessageItem(id: 'm4', senderName: 'Trần Quốc Bảo', content: 'Ok luôn, chiều nay mình dựng widget Flutter theo đúng thông số này nhé.', sentAt: _ago(minutes: 10)),
    ],
  };

  var _nextId = 100;

  static DateTime _ago({int days = 0, int minutes = 0}) =>
      DateTime.now().subtract(Duration(days: days, minutes: minutes));

  int _indexOf(String id) {
    final index = _conversations.indexWhere((c) => c.id == id);
    if (index < 0) throw StateError('Không tìm thấy cuộc trò chuyện $id');
    return index;
  }

  @override
  Future<List<ConversationSummary>> getConversations() async {
    final list = [..._conversations];
    list.sort((a, b) => (b.lastMessageAt ?? DateTime(0))
        .compareTo(a.lastMessageAt ?? DateTime(0)));
    return list;
  }

  @override
  Future<ConversationSummary> getConversation(String id) async =>
      _conversations[_indexOf(id)];

  @override
  Future<List<ContactItem>> getContacts() async => _contacts;

  @override
  Future<List<ContactItem>> getMembers(String conversationId) async {
    final ids = _conversations[_indexOf(conversationId)].memberIds;
    return _contacts.where((c) => ids.contains(c.id)).toList();
  }

  @override
  Future<List<ChatMessageItem>> getMessages(String conversationId) async =>
      [...?_messages[conversationId]];

  @override
  Future<ChatMessageItem> sendMessage(String conversationId, String content) async {
    final index = _indexOf(conversationId);
    final message = ChatMessageItem(
      id: 'm${_nextId++}',
      senderName: 'Tôi',
      content: content,
      sentAt: DateTime.now(),
      isMine: true,
    );
    (_messages[conversationId] ??= []).add(message);
    _conversations[index] = _conversations[index].copyWith(
      lastMessage: 'Bạn: $content',
      lastMessageAt: message.sentAt,
    );
    return message;
  }

  @override
  Future<ConversationSummary> createConversation(List<int> memberIds) async {
    final members = _contacts.where((c) => memberIds.contains(c.id)).toList();
    final isPrivate = members.length == 1;

    if (isPrivate) {
      for (final c in _conversations) {
        if (!c.isGroup && c.memberIds.contains(members.first.id)) return c;
      }
    }

    final conversation = ConversationSummary(
      id: '${_nextId++}',
      type: isPrivate ? ConversationType.PRIVATE : ConversationType.GROUP,
      name: members.map((c) => c.fullName).join(', '),
      lastMessageAt: DateTime.now(),
      isOnline: members.any((c) => c.isOnline),
      memberIds: members.map((c) => c.id).toList(),
    );
    _conversations.add(conversation);
    return conversation;
  }

  @override
  Future<void> markAsRead(String conversationId) async {
    final index = _indexOf(conversationId);
    _conversations[index] = _conversations[index].copyWith(unreadCount: 0);
  }

  @override
  Future<void> setMuted(String conversationId, bool muted) async {
    final index = _indexOf(conversationId);
    _conversations[index] = _conversations[index].copyWith(isMuted: muted);
  }

  @override
  Future<void> leaveConversation(String conversationId) async {
    _conversations.removeAt(_indexOf(conversationId));
    _messages.remove(conversationId);
  }
}
