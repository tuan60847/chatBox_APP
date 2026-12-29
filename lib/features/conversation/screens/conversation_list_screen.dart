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
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chat, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Text(
              'Tin nhắn',
              style: AppTextStyles.headlineSM.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: () => context.push('/conversations/new'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
              ),
              icon: const Icon(Icons.edit_square, size: 17),
              label: const Text(
                'Nhắn mới',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: AppSearchField(
              hintText: 'Tìm kiếm tin nhắn, đồng nghiệp...',
              onChanged: ref.read(conversationQueryProvider.notifier).setQuery,
            ),
          ),

          const Divider(height: 1, thickness: 1, color: Color(0xFFEDEDF2)),

          Expanded(
            child: AsyncView(
              value: conversations,
              onRetry: () => ref.invalidate(conversationListProvider),
              builder: (list) => list.isEmpty
                  ? const Center(child: Text('Chưa có cuộc trò chuyện'))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 4),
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
