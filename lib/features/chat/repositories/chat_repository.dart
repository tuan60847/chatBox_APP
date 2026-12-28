import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/providers/auth_controller.dart';
import '../../contacts/models/contact_item.dart';
import '../../conversation/models/conversation_summary.dart';
import '../models/chat_message_item.dart';
import 'fake_chat_repository.dart';

/// Cổng dữ liệu của phần chat. ViewModel chỉ biết interface này.
abstract interface class ChatRepository {
  Future<List<ConversationSummary>> getConversations();
  Future<ConversationSummary> getConversation(String id);
  Future<List<ContactItem>> getContacts();
  Future<List<ContactItem>> getMembers(String conversationId);
  Future<List<ChatMessageItem>> getMessages(String conversationId);
  Future<ChatMessageItem> sendMessage(String conversationId, String content);
  Future<ConversationSummary> createConversation(List<int> memberIds);
  Future<void> markAsRead(String conversationId);
  Future<void> setMuted(String conversationId, bool muted);
  Future<void> leaveConversation(String conversationId);
}

/// Đổi sang bản gọi API thật tại đây.
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  // Đổi tài khoản thì tạo lại dữ liệu.
  ref.watch(authControllerProvider.select((auth) => auth.value?.id));
  return FakeChatRepository();
});
