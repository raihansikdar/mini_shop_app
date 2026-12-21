import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/features/home/views/screen/home_screen.dart';

class AppRouting {
  AppRouting._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutesPath.homeScreen,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutesPath.homeScreen,
        pageBuilder: (context, state) =>
            _buildPage(context, state, const HomeScreen()),
      ),
    ],
  );

  static CustomTransitionPage _buildPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 150),
    );
  }
}
