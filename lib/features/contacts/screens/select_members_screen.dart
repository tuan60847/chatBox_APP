import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/features/contacts/models/contact_item.dart';
import 'package:chatappmobile/features/contacts/view_models/select_members_view_model.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:chatappmobile/shared/widgets/app_search_field.dart';
import 'package:chatappmobile/shared/widgets/async_view.dart';
import 'package:chatappmobile/shared/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SelectMembersScreen extends ConsumerWidget {
  const SelectMembersScreen({super.key});

  Future<void> _submit(BuildContext context, WidgetRef ref) async {
    try {
      final id = await ref.read(selectMembersProvider.notifier).submit();
      if (id != null && context.mounted) {
        context.pushReplacement('/chat/$id');
      }
    } catch (e) {
      debugPrint('Lỗi tạo cuộc trò chuyện: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không tạo được cuộc trò chuyện')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(selectMembersProvider);
    final data = state.value;
    final count = data?.selectedIds.length ?? 0;
    final canSubmit = count > 0 && !(data?.isSubmitting ?? false);

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).selectMembers)),
      body: AsyncView(
        value: state,
        onRetry: () => ref.invalidate(selectMembersProvider),
        builder: (data) {
          final viewModel = ref.read(selectMembersProvider.notifier);
          final list = data.filtered;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AppSearchField(
                  hintText: AppLocalizations.of(context).searchByNameOrRole,
                  onChanged: viewModel.search,
                ),
              ),
              if (data.selected.isNotEmpty)
                SizedBox(
                  height: 56,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      for (final c in data.selected)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: InputChip(
                            avatar: UserAvatar(name: c.fullName, radius: 12),
                            label: Text(c.fullName),
                            onDeleted: () => viewModel.toggle(c.id),
                          ),
                        ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(
                      context,
                    )!.teamMembers(data.contacts.length),
                    style: AppTextStyles.labelMD,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: list.length,
                  itemBuilder: (context, index) => _ContactCard(
                    contact: list[index],
                    selected: data.selectedIds.contains(list[index].id),
                    onTap: () => viewModel.toggle(list[index].id),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: canSubmit ? () => _submit(context, ref) : null,
            child: Text(
              count > 1
                  ? AppLocalizations.of(context)!.confirmCreateGroup(count)
                  : AppLocalizations.of(context)!.startConversation,
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.contact,
    required this.selected,
    required this.onTap,
  });

  final ContactItem contact;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    color: selected ? AppColors.secondaryContainer : AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(
        color: selected ? AppColors.primary : AppColors.surfaceContainer,
      ),
    ),
    child: ListTile(
      onTap: onTap,
      leading: UserAvatar(name: contact.fullName, isOnline: contact.isOnline),
      title: Text(contact.fullName, style: AppTextStyles.titleMD),
      subtitle: Text(
        contact.isOnline
            ? '${contact.title}\n${AppLocalizations.of(context)!.activeNow}'
            : contact.title,
        style: AppTextStyles.bodySM,
      ),
      trailing: Icon(
        selected ? Icons.check_box : Icons.radio_button_unchecked,
        color: selected ? AppColors.primary : AppColors.outline,
      ),
    ),
  );
}
