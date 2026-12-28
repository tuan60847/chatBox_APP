import 'package:chatappmobile/features/chat/repositories/chat_repository.dart';
import 'package:chatappmobile/features/contacts/models/contact_item.dart';
import 'package:chatappmobile/features/conversation/view_models/conversation_list_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectMembersState {
  final List<ContactItem> contacts;
  final Set<int> selectedIds;
  final String query;
  final bool isSubmitting;

  const SelectMembersState({
    required this.contacts,
    this.selectedIds = const {},
    this.query = '',
    this.isSubmitting = false,
  });

  List<ContactItem> get filtered {
    final q = query.trim().toLowerCase();
    return contacts
        .where(
          (c) =>
              c.fullName.toLowerCase().contains(q) ||
              c.title.toLowerCase().contains(q),
        )
        .toList();
  }

  List<ContactItem> get selected =>
      contacts.where((c) => selectedIds.contains(c.id)).toList();

  SelectMembersState copyWith({
    Set<int>? selectedIds,
    String? query,
    bool? isSubmitting,
  }) => SelectMembersState(
    contacts: contacts,
    selectedIds: selectedIds ?? this.selectedIds,
    query: query ?? this.query,
    isSubmitting: isSubmitting ?? this.isSubmitting,
  );
}

final selectMembersProvider =
    AsyncNotifierProvider.autoDispose<
      SelectMembersViewModel,
      SelectMembersState
    >(SelectMembersViewModel.new);

class SelectMembersViewModel extends AsyncNotifier<SelectMembersState> {
  @override
  Future<SelectMembersState> build() async => SelectMembersState(
    contacts: await ref.watch(chatRepositoryProvider).getContacts(),
  );

  void search(String query) {
    final current = state.value;
    if (current != null) state = AsyncData(current.copyWith(query: query));
  }

  void toggle(int id) {
    final current = state.value;
    if (current == null) return;
    final ids = {...current.selectedIds};
    if (!ids.remove(id)) ids.add(id);
    state = AsyncData(current.copyWith(selectedIds: ids));
  }

  /// Trả về id cuộc trò chuyện vừa tạo, null nếu chưa thể tạo.
  Future<String?> submit() async {
    final current = state.value;
    if (current == null ||
        current.selectedIds.isEmpty ||
        current.isSubmitting) {
      return null;
    }
    state = AsyncData(current.copyWith(isSubmitting: true));
    try {
      final conversation = await ref
          .read(chatRepositoryProvider)
          .createConversation(current.selectedIds.toList());
      ref.invalidate(conversationListProvider);
      return conversation.id;
    } finally {
      if (ref.mounted) {
        state = AsyncData(current.copyWith(isSubmitting: false));
      }
    }
  }
}
