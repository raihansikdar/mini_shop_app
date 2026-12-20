import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';

class AppRouting {
  AppRouting._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutesPath.noticeBoardScreen,
    debugLogDiagnostics: true,
    routes: [
      // GoRoute(
      //   path: RoutesPath.noticeBoardScreen,
      //   pageBuilder: (context, state) =>
      //       _buildPage(context, state, const NoticeBoardScreen()),
      // ),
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
