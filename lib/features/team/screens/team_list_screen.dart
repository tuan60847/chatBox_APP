import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/features/conversation/view_models/conversation_list_view_model.dart';
import 'package:chatappmobile/shared/widgets/app_search_field.dart';
import 'package:chatappmobile/shared/widgets/async_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TeamListScreen extends ConsumerWidget {
  const TeamListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(conversationQueryProvider);

    final conversations = ref
        .watch(conversationListProvider)
        .whenData(
          (list) => filterConversations(
            list.where((item) => item.isGroup).toList(),
            query,
          ),
        );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.groups,
                      color: Colors.white,
                      size: 23,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Đội Nhóm',
                      style: AppTextStyles.headlineSM.copyWith(
                        color: const Color(0xFF222222),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.push('/conversations/new'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    icon: const Icon(Icons.add, size: 17),
                    label: const Text(
                      'Tạo nhóm',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // SEARCH
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: AppSearchField(
                hintText: 'Tìm kiếm đội nhóm...',
                onChanged: ref
                    .read(conversationQueryProvider.notifier)
                    .setQuery,
              ),
            ),

            const Divider(height: 1, thickness: 1, color: Color(0xFFEDEDF2)),

            // CONTENT
            Expanded(
              child: AsyncView(
                value: conversations,
                onRetry: () => ref.invalidate(conversationListProvider),
                builder: (list) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LỜI MỜI THAM GIA
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Chức năng lời mời đang được phát triển',
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE9EDFF),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFFD4DCFA)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: const Icon(
                                  Icons.mail_outline,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Lời mời tham gia',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF25283B),
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'Xem lời mời tham gia đội nhóm',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF77798B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: Color(0xFF424655),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // TIÊU ĐỀ DANH SÁCH
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 8, 16, 8),
                      child: Text(
                        'Đội nhóm của tôi (${list.length})',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF454545),
                        ),
                      ),
                    ),

                    // DANH SÁCH NHÓM
                    Expanded(
                      child: list.isEmpty
                          ? const Center(
                              child: Text(
                                'Chưa có đội nhóm nào',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                              itemCount: list.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final team = list[index];

                                return _TeamCard(
                                  name: team.name,
                                  memberCount: team.memberIds.length,
                                  onTap: () {
                                    context.push('/chat/${team.id}');
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// TEAM CARD
// =====================================================

class _TeamCard extends StatelessWidget {
  const _TeamCard({
    required this.name,
    required this.memberCount,
    required this.onTap,
  });

  final String name;
  final int memberCount;
  final VoidCallback onTap;

  String get initials {
    final words = name.trim().split(RegExp(r'\s+'));

    if (words.isEmpty || words.first.isEmpty) return 'TM';

    if (words.length == 1) {
      return words.first
          .substring(0, words.first.length > 2 ? 2 : words.first.length)
          .toUpperCase();
    }

    return '${words.first[0]}${words.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFEAEAF0)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFE3E8FF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Text(
                  initials,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF252525),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Đội nhóm ChatMESSAGE',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: Color(0xFF777777)),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF16864A),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '$memberCount thành viên',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF555555),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
