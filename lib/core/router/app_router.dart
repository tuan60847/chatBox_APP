import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/auth/screens/login_screen.dart';
import 'package:chatappmobile/features/auth/screens/splash_screen.dart';
import 'package:chatappmobile/features/home/screens/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(authControllerProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final location = state.matchedLocation;

      if (auth.isLoading || auth.hasError) {
        return location == '/splash' ? null : '/splash';
      }
      if (auth.value == null) {
        return location == '/login' ? null : '/login';
      }
      return (location == '/login' || location == '/splash') ? '/' : null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/', builder: (_, _) => const HomeScreen()),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
