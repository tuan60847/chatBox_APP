import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);

    return Scaffold(
      body: Center(
        child: auth.hasError && !auth.isLoading
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Không thể kết nối đến máy chủ'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => ref.invalidate(authControllerProvider),
                    child: const Text('Thử lại'),
                  ),
                ],
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
