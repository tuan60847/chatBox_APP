import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/conversation/screens/conversation_list_screen.dart';
import 'package:chatappmobile/features/team/screens/team_list_screen.dart';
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
          const TeamListScreen(),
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
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1, thickness: 1, color: Color(0xFFE2E1ED)),
          NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: Colors.white,
              indicatorColor: Colors.transparent,

              iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
                (states) => IconThemeData(
                  color: states.contains(WidgetState.selected)
                      ? AppColors.primary
                      : Colors.grey,
                ),
              ),

              labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
                (states) => TextStyle(
                  color: states.contains(WidgetState.selected)
                      ? AppColors.primary
                      : Colors.grey,
                  fontSize: 12,
                  fontWeight: states.contains(WidgetState.selected)
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ),
            child: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.chat_bubble_outline),
                  selectedIcon: const Icon(Icons.chat_bubble),
                  label: l10n.sendMessage,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.groups_outlined),
                  selectedIcon: const Icon(Icons.groups),
                  label: l10n.teams,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.call_outlined),
                  selectedIcon: const Icon(Icons.call),
                  label: l10n.calls,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.person_outline),
                  selectedIcon: const Icon(Icons.person),
                  label: l10n.profile,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
