import 'package:chatappmobile/features/chat/repositories/chat_repository.dart';
import 'package:chatappmobile/features/contacts/models/contact_item.dart';
import 'package:chatappmobile/features/conversation/models/conversation_summary.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'conversation_list_view_model.dart';

class ConversationInfoState {
  final ConversationSummary conversation;
  final List<ContactItem> members;

  const ConversationInfoState({
    required this.conversation,
    required this.members,
  });
}

final conversationInfoProvider = AsyncNotifierProvider.autoDispose
    .family<ConversationInfoViewModel, ConversationInfoState, String>(
      ConversationInfoViewModel.new,
    );

class ConversationInfoViewModel extends AsyncNotifier<ConversationInfoState> {
  ConversationInfoViewModel(this.conversationId);

  final String conversationId;

  @override
  Future<ConversationInfoState> build() async {
    final repository = ref.watch(chatRepositoryProvider);
    return ConversationInfoState(
      conversation: await repository.getConversation(conversationId),
      members: await repository.getMembers(conversationId),
    );
  }

  Future<void> toggleMute() async {
    final current = state.value;
    if (current == null) return;
    final repository = ref.read(chatRepositoryProvider);
    await repository.setMuted(conversationId, !current.conversation.isMuted);
    if (!ref.mounted) return;
    ref.invalidateSelf();
    ref.invalidate(conversationListProvider);
  }

  Future<void> leave() async {
    await ref.read(chatRepositoryProvider).leaveConversation(conversationId);
    if (ref.mounted) ref.invalidate(conversationListProvider);
  }
}
