import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/chat_time_formatter.dart';
import 'package:chatappmobile/features/conversation/models/conversation_summary.dart';
import 'package:chatappmobile/shared/widgets/user_avatar.dart';
import 'package:flutter/material.dart';

class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final ConversationSummary conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final unread = conversation.unreadCount;
    return ListTile(
      onTap: onTap,
      leading: UserAvatar(
        name: conversation.name,
        isOnline: conversation.isOnline,
      ),
      title: Text(
        conversation.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.titleMD,
      ),
      subtitle: Text(
        conversation.lastMessage,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.bodyMD.copyWith(color: AppColors.outline),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formatListTime(conversation.lastMessageAt),
            style: AppTextStyles.bodySM,
          ),
          if (unread > 0) ...[
            const SizedBox(height: 4),
            Badge(label: Text('$unread'), backgroundColor: AppColors.primary),
          ],
        ],
      ),
    );
  }
}
