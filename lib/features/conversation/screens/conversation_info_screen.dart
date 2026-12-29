import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/show_not_supported.dart';
import 'package:chatappmobile/features/conversation/view_models/conversation_info_view_model.dart';
import 'package:chatappmobile/shared/widgets/async_view.dart';
import 'package:chatappmobile/shared/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ConversationInfoScreen extends ConsumerWidget {
  const ConversationInfoScreen({super.key, required this.conversationId});

  final String conversationId;

  Future<void> _leave(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Rời nhóm?'),
        content: const Text('Bạn sẽ không còn nhận tin nhắn của nhóm này.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Rời nhóm'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    try {
      await ref.read(conversationInfoProvider(conversationId).notifier).leave();
      if (context.mounted) context.go('/');
    } catch (e) {
      debugPrint('Lỗi rời nhóm: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Không rời được nhóm')));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = conversationInfoProvider(conversationId);
    final state = ref.watch(provider);
    final isGroup = state.value?.conversation.isGroup ?? true;

    return Scaffold(
      appBar: AppBar(
        title: Text(isGroup ? 'Thông tin nhóm' : 'Thông tin trò chuyện'),
      ),
      body: AsyncView(
        value: state,
        onRetry: () => ref.invalidate(provider),
        builder: (data) {
          final conversation = data.conversation;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(child: UserAvatar(name: conversation.name, radius: 40)),
              const SizedBox(height: 12),
              Text(
                conversation.name,
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineSM,
              ),
              if (conversation.isGroup)
                Text(
                  '${data.members.length} thành viên · ${data.members.where((m) => m.isOnline).length} đang hoạt động',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMD,
                ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _ActionButton(
                    icon: Icons.search,
                    label: 'Tìm kiếm',
                    onTap: () => showNotSupported(context),
                  ),
                  _ActionButton(
                    icon: conversation.isMuted
                        ? Icons.notifications_off
                        : Icons.notifications_off_outlined,
                    label: conversation.isMuted
                        ? 'Bật thông báo'
                        : 'Tắt thông báo',
                    onTap: () => ref.read(provider.notifier).toggleMute(),
                  ),
                  _ActionButton(
                    icon: Icons.folder_outlined,
                    label: 'Tệp đã gửi',
                    onTap: () => showNotSupported(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Thành viên (${data.members.length})',
                      style: AppTextStyles.titleMD,
                    ),
                  ),
                  if (conversation.isGroup)
                    TextButton.icon(
                      onPressed: () => showNotSupported(context),
                      icon: const Icon(Icons.person_add_alt),
                      label: const Text('Thêm thành viên'),
                    ),
                ],
              ),
              for (final member in data.members)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: UserAvatar(
                    name: member.fullName,
                    isOnline: member.isOnline,
                  ),
                  title: Text(member.fullName, style: AppTextStyles.labelLG),
                  //subtitle: Text(member.title, style: AppTextStyles.bodySM),
                  trailing: conversation.isGroup && member.isAdmin
                      ? const Chip(label: Text('Trưởng nhóm'))
                      : null,
                ),
              if (conversation.isGroup) ...[
                const SizedBox(height: 16),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.errorContainer,
                    foregroundColor: AppColors.error,
                  ),
                  onPressed: () => _leave(context, ref),
                  icon: const Icon(Icons.logout),
                  label: const Text('Rời nhóm'),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      elevation: 0,
      color: AppColors.secondaryContainer,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: AppTextStyles.labelSM,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
