import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/conversation/screens/conversation_list_screen.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Khung chứa thanh điều hướng dưới.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authControllerProvider).value;

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          const ConversationListScreen(),
          Center(child: Text(l10n.teamsComingSoon)),
          Center(child: Text(l10n.callsComingSoon)),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(user?.fullName ?? ''),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () =>
                      ref.read(authControllerProvider.notifier).logout(),
                  icon: const Icon(Icons.logout),
                  label: Text(l10n.logout),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.chat_bubble_outline),
            selectedIcon: const Icon(Icons.chat_bubble),
            label: l10n.sendMessage,
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            label: l10n.teams,
          ),
          NavigationDestination(
            icon: const Icon(Icons.call_outlined),
            label: l10n.calls,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: l10n.profile,
          ),
        ],
      ),
    );
  }
}
