import 'package:chatappmobile/features/chat/repositories/chat_repository.dart';
import 'package:chatappmobile/features/conversation/models/conversation_summary.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final conversationListProvider =
    AsyncNotifierProvider<ConversationListViewModel, List<ConversationSummary>>(
      ConversationListViewModel.new,
    );

class ConversationListViewModel
    extends AsyncNotifier<List<ConversationSummary>> {
  @override
  Future<List<ConversationSummary>> build() =>
      ref.watch(chatRepositoryProvider).getConversations();
}

final conversationQueryProvider =
    NotifierProvider.autoDispose<ConversationQuery, String>(
      ConversationQuery.new,
    );

class ConversationQuery extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value;
}

final filteredConversationsProvider =
    Provider.autoDispose<AsyncValue<List<ConversationSummary>>>((ref) {
      final query = ref.watch(conversationQueryProvider).trim().toLowerCase();
      return ref
          .watch(conversationListProvider)
          .whenData(
            (list) => list
                .where((c) => c.name.toLowerCase().contains(query))
                .toList(),
          );
    });
