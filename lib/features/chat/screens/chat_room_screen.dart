import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/chat_time_formatter.dart';
import 'package:chatappmobile/core/utils/show_not_supported.dart';
import 'package:chatappmobile/features/chat/models/chat_message_item.dart';
import 'package:chatappmobile/features/chat/view_models/chat_room_view_model.dart';
import 'package:chatappmobile/features/chat/widgets/message_bubble.dart';
import 'package:chatappmobile/shared/widgets/async_view.dart';
import 'package:chatappmobile/shared/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChatRoomScreen extends ConsumerStatefulWidget {
  const ChatRoomScreen({super.key, required this.conversationId});

  final String conversationId;

  @override
  ConsumerState<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends ConsumerState<ChatRoomScreen> {
  final _input = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _input.text;
    if (_sending || text.trim().isEmpty) return;
    setState(() => _sending = true);
    try {
      await ref
          .read(chatRoomProvider(widget.conversationId).notifier)
          .send(text);
      if (mounted) _input.clear();
    } catch (e) {
      debugPrint('Lỗi gửi tin nhắn: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Gửi tin nhắn thất bại')));
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = chatRoomProvider(widget.conversationId);
    final state = ref.watch(provider);
    final data = state.value;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: data == null
            ? null
            : InkWell(
                onTap: () =>
                    context.push('/chat/${widget.conversationId}/info'),
                child: Row(
                  children: [
                    UserAvatar(name: data.conversation.name, radius: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.conversation.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.titleMD,
                          ),
                          Text(
                            data.conversation.isGroup
                                ? '${data.conversation.memberIds.length} thành viên · ${data.onlineCount} đang hoạt động'
                                : data.conversation.isOnline
                                ? 'Đang hoạt động'
                                : 'Ngoại tuyến',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySM,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
        actions: [
          IconButton(
            tooltip: 'Gọi thoại',
            icon: const Icon(Icons.call_outlined),
            onPressed: () => showNotSupported(context),
          ),
          IconButton(
            tooltip: 'Gọi video',
            icon: const Icon(Icons.videocam_outlined),
            onPressed: () => showNotSupported(context),
          ),
        ],
      ),
      body: AsyncView(
        value: state,
        onRetry: () => ref.invalidate(provider),
        builder: (data) => Column(
          children: [
            Expanded(child: _MessageList(messages: data.messages)),
            const Divider(height: 1, thickness: 1, color: Color(0xFFE2E1ED)),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    // Nút đính kèm
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: IconButton(
                        tooltip: 'Đính kèm',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFFF4F3FF),
                          foregroundColor: const Color(0xFF424655),
                          padding: EdgeInsets.zero,
                        ),
                        icon: const Icon(Icons.attach_file, size: 22),
                        onPressed: () => showNotSupported(context),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Ô nhập tin nhắn
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: TextField(
                          controller: _input,
                          minLines: 1,
                          maxLines: 1,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            hintText: 'Nhập tin nhắn...',
                            hintStyle: const TextStyle(
                              color: Color(0xFF555566),
                              fontSize: 15,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFF4F3FF),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E1ED),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E1ED),
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E1ED),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Nút gửi
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: IconButton(
                        tooltip: 'Gửi',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF0757D5),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.zero,
                        ),
                        icon: const Icon(Icons.send_rounded, size: 21),
                        onPressed: _sending ? null : _send,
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

class _MessageList extends StatelessWidget {
  const _MessageList({required this.messages});

  final List<ChatMessageItem> messages;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return const Center(child: Text('Chưa có tin nhắn'));
    }
    // reverse: luôn đứng ở tin mới nhất.
    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.all(16),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final i = messages.length - 1 - index;
        final message = messages[i];
        final day = formatDayLabel(message.sentAt);
        final showDay = i == 0 || formatDayLabel(messages[i - 1].sentAt) != day;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showDay)
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F3FF),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    day,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF424252),
                    ),
                  ),
                ),
              ),

            MessageBubble(message: message),
          ],
        );
      },
    );
  }
}
