import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/features/home/views/screen/home_screen.dart';
import 'package:mini_shop_app/features/search/views/screen/search_screen.dart';
import 'package:mini_shop_app/features/product_details/views/screen/product_details_screen.dart';
import 'package:mini_shop_app/features/cart/views/cart_screen.dart';
import 'package:mini_shop_app/features/cart/views/checkout_screen.dart';
import 'package:mini_shop_app/features/cart/views/order_success_screen.dart';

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
      GoRoute(
        path: RoutesPath.homeScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const HomeScreen(),
          transition: PageTransition.fade,
        ),
      ),
      GoRoute(
        path: RoutesPath.searchScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const SearchScreen(),
          transition: PageTransition.rightToLeft,
        ),
      ),

      GoRoute(
        path: RoutesPath.productDetailsScreen,
        pageBuilder: (context, state) {
          final extra = state.extra;
          final int id = extra is Map ? extra['id'] as int : extra as int;
          final String? thumbnail = extra is Map ? extra['thumbnail'] as String? : null;
          final images = extra is Map && extra['images'] is List
              ? (extra['images'] as List).whereType<String>().toList()
              : <String>[];
          return _buildPage(
          context,
          state,
           ProductDetailsScreen(
             productId: id,
             initialThumbnail: thumbnail,
             initialImages: images,
           ),
          transition: PageTransition.rightToLeft,
        );
       }
      ),
      GoRoute(
        path: RoutesPath.cartScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const CartScreen(),
          transition: PageTransition.rightToLeft,
        ),
      ),
      GoRoute(
        path: RoutesPath.checkoutScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const CheckoutScreen(),
          transition: PageTransition.rightToLeft,
        ),
      ),
      GoRoute(
        path: RoutesPath.orderSuccessScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const OrderSuccessScreen(),
          transition: PageTransition.fade,
        ),
      ),
    ],
  );

  static CustomTransitionPage _buildPage(
      BuildContext context,
      GoRouterState state,
      Widget child, {
        PageTransition transition = PageTransition.fade,
      }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,

      transitionDuration: const Duration(milliseconds: 600),
      reverseTransitionDuration: const Duration(milliseconds: 600),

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
