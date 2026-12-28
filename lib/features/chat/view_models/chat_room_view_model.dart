import 'package:chatappmobile/features/chat/models/chat_message_item.dart';
import 'package:chatappmobile/features/chat/repositories/chat_repository.dart';
import 'package:chatappmobile/features/conversation/models/conversation_summary.dart';
import 'package:chatappmobile/features/conversation/view_models/conversation_list_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatRoomState {
  final ConversationSummary conversation;
  final List<ChatMessageItem> messages;
  final int onlineCount;

  const ChatRoomState({
    required this.conversation,
    required this.messages,
    required this.onlineCount,
  });
}

final chatRoomProvider = AsyncNotifierProvider.autoDispose
    .family<ChatRoomViewModel, ChatRoomState, String>(ChatRoomViewModel.new);

class ChatRoomViewModel extends AsyncNotifier<ChatRoomState> {
  ChatRoomViewModel(this.conversationId);

  final String conversationId;

  @override
  Future<ChatRoomState> build() async {
    final repository = ref.watch(chatRepositoryProvider);
    await repository.markAsRead(conversationId);
    final conversation = await repository.getConversation(conversationId);
    final members = await repository.getMembers(conversationId);
    final messages = await repository.getMessages(conversationId);
    if (ref.mounted) ref.invalidate(conversationListProvider);

    return ChatRoomState(
      conversation: conversation,
      messages: messages,
      onlineCount: members.where((m) => m.isOnline).length,
    );
  }

  Future<void> send(String text) async {
    final content = text.trim();
    final current = state.value;
    if (content.isEmpty || current == null) return;

    final repository = ref.read(chatRepositoryProvider);
    await repository.sendMessage(conversationId, content);
    final messages = await repository.getMessages(conversationId);
    if (!ref.mounted) return;

    state = AsyncData(
      ChatRoomState(
        conversation: current.conversation,
        messages: messages,
        onlineCount: current.onlineCount,
      ),
    );
    ref.invalidate(conversationListProvider);
  }
}
