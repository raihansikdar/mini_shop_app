// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:mini_shop_app/config/routes/routes_path.dart';
// import 'package:mini_shop_app/features/home/views/screen/home_screen.dart';
//
// class AppRouting {
//   AppRouting._();
//
//   static final GlobalKey<NavigatorState> navigatorKey =
//       GlobalKey<NavigatorState>();
//
//   static final GoRouter router = GoRouter(
//     navigatorKey: navigatorKey,
//     initialLocation: RoutesPath.homeScreen,
//     debugLogDiagnostics: true,
//     routes: [
//       GoRoute(
//         path: RoutesPath.homeScreen,
//         pageBuilder: (context, state) =>
//             _buildPage(context, state, const HomeScreen()),
//       ),
//     ],
//   );
//
//   static CustomTransitionPage _buildPage(
//     BuildContext context,
//     GoRouterState state,
//     Widget child,
//   ) {
//     return CustomTransitionPage(
//       key: state.pageKey,
//       child: child,
//       transitionsBuilder: (context, animation, secondaryAnimation, child) {
//         return FadeTransition(opacity: animation, child: child);
//       },
//       transitionDuration: const Duration(milliseconds: 150),
//     );
//   }
//
// }



import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/features/home/views/screen/home_screen.dart';
import 'package:mini_shop_app/features/product_details/views/screen/product_details_screen.dart';

// Animation Types
enum PageTransition {
  fade,
  rightToLeft,
  leftToRight,
  bottomToTop,
  topToBottom,
}

class AppRouting {
  AppRouting._();

  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutesPath.homeScreen,
    debugLogDiagnostics: true,

    routes: [
      // Home Screen
      GoRoute(
        path: RoutesPath.homeScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const HomeScreen(),
          transition: PageTransition.fade,
        ),
      ),

      // Product Details Screen
      GoRoute(
        path: RoutesPath.productDetailsScreen,
        pageBuilder: (context, state) {
          final int id = state.extra as int;
          return _buildPage(
          context,
          state,
           ProductDetailsScreen(productId: id,),
          transition: PageTransition.rightToLeft,
        );
       }
      ),
    ],
  );

  // Reusable Page Transition
  static CustomTransitionPage _buildPage(
      BuildContext context,
      GoRouterState state,
      Widget child, {
        PageTransition transition = PageTransition.fade,
      }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,

      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 300),

      transitionsBuilder: (
          context,
          animation,
          secondaryAnimation,
          child,
          ) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
          reverseCurve: Curves.easeInOut,
        );

        switch (transition) {
          case PageTransition.fade:
            return FadeTransition(
              opacity: curvedAnimation,
              child: child,
            );

          case PageTransition.rightToLeft:
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: child,
            );

          case PageTransition.leftToRight:
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(-1, 0),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: child,
            );

          case PageTransition.bottomToTop:
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: child,
            );

          case PageTransition.topToBottom:
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -1),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: child,
            );
        }
      },
    );
  }
}
