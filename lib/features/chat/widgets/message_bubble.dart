import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/chat_time_formatter.dart';
import 'package:chatappmobile/features/chat/models/chat_message_item.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:chatappmobile/shared/widgets/user_avatar.dart';
import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final ChatMessageItem message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mine = message.isMine;
    final time = formatTime(message.sentAt);

    final bubble = Column(
      crossAxisAlignment: mine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        if (!mine) Text(message.senderName, style: AppTextStyles.labelSM),
        const SizedBox(height: 4),
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.72,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: mine ? AppColors.primary : AppColors.secondaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message.content,
            style: AppTextStyles.bodyLG.copyWith(
              color: mine ? AppColors.surface : Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          mine ? '$time · ${message.isRead ? l10n.seen : l10n.sent}' : time,
          style: AppTextStyles.bodySM.copyWith(color: AppColors.outline),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: mine
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!mine) ...[
            UserAvatar(name: message.senderName, radius: 16),
            const SizedBox(width: 8),
          ],
          Flexible(child: bubble),
        ],
      ),
    );
  }
}
