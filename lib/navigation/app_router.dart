import 'package:go_router/go_router.dart';
import '../features/auth/providers/auth_provider.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/home/screens/home_screen.dart';

class AppRouter {
  static GoRouter router(AuthProvider authProvider) {
    return GoRouter(
      refreshListenable: authProvider,
      initialLocation: '/',
      redirect: (context, state) {
        final status = authProvider.status;
        final isLoading = status == AuthStatus.loading;
        final isAuth = status == AuthStatus.authenticated;
        final isSplash = state.matchedLocation == '/';
        final isLogin = state.matchedLocation == '/login';

        if (isLoading) return isSplash ? null : '/';
        if (!isAuth && !(isSplash || isLogin)) return '/';
        if (isAuth && (isLogin || isSplash)) return '/home';
        return null;
      },
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
        GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
        GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
      ],
    );
  }
}
