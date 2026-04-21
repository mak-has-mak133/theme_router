import 'package:api_http/presentation/screens/login_screen.dart';
import 'package:api_http/presentation/screens/register_screen.dart';
import 'package:go_router/go_router.dart';

enum AppRoutes {
  root("/register"),
  login("/login");

  final String path;
  const AppRoutes(this.path);
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.root.path,

  routes: [
    GoRoute(
      path: AppRoutes.root.path,
      builder: (context, state) => RegisterScreen(),
    ),
    GoRoute(
      path: AppRoutes.login.path,
      builder: (context, state) => LoginScreen(),
    ),
  ],
);
