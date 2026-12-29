import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/features/conversation/view_models/conversation_list_view_model.dart';
import 'package:chatappmobile/features/conversation/widgets/conversation_tile.dart';
import 'package:chatappmobile/shared/widgets/app_search_field.dart';
import 'package:chatappmobile/shared/widgets/async_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ConversationListScreen extends ConsumerWidget {
  const ConversationListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(conversationQueryProvider);
    final conversations = ref
        .watch(conversationListProvider)
        .whenData((list) => filterConversations(list, query));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tin nhắn',
          style: AppTextStyles.headlineSM.copyWith(color: AppColors.primary),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: () => context.push('/conversations/new'),
              icon: const Icon(Icons.edit_square, size: 18),
              label: const Text('Nhắn mới'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: AppSearchField(
              hintText: 'Tìm kiếm tin nhắn, đồng nghiệp...',
              onChanged: ref.read(conversationQueryProvider.notifier).setQuery,
            ),
          ),
          Expanded(
            child: AsyncView(
              value: conversations,
              onRetry: () => ref.invalidate(conversationListProvider),
              builder: (list) => list.isEmpty
                  ? const Center(child: Text('Chưa có cuộc trò chuyện'))
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, index) => ConversationTile(
                        conversation: list[index],
                        onTap: () => context.push('/chat/${list[index].id}'),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
