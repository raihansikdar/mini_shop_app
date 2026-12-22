import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/config/routes/app_routing.dart';
import 'package:mini_shop_app/core/constant/app_constant.dart';
import 'package:mini_shop_app/core/services/internet_service/connectivity_service.dart';
import 'package:mini_shop_app/core/utility/style/theme/app_theme.dart';

import '../core/utility/common_riverpod/theme/theme_provider.dart';

class MiniShopApp extends ConsumerStatefulWidget {
  const MiniShopApp({super.key});

  @override
  ConsumerState<MiniShopApp> createState() => _MiniShopAppState();
}

class _MiniShopAppState extends ConsumerState<MiniShopApp> {

  final connectivity = InternetConnectivityService.instance;


  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {

      WidgetsBinding.instance.addPostFrameCallback((_) async{
        await connectivity.checkInitialInternetConnection();
        connectivity.checkInternetConnectivityStatus();
      });
    });
  }

  @override
  void dispose() {
    connectivity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    // final fontSize = ref.watch(fontSizeProvider);
    // final currentLocale = ref.watch(languageProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final shortestSide = constraints.smallest.shortestSide;
        final isTablet = shortestSide >= 600;
        final isLandscape = constraints.maxWidth > constraints.maxHeight;

        final Size designSize;
        if (isTablet) {
          designSize = isLandscape ? const Size(900, 460) : const Size(768, 1024);
        } else {
          designSize = isLandscape ? const Size(750,480) : const Size(360, 690);
        }

        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp.router(
              scaffoldMessengerKey: connectivity.globalKey,
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouting.router,
              title: AppConstant.appName,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: themeMode,
              // builder: (context, child) {
              //   final mediaQuery = MediaQuery.of(context);
              //   final platformScale = mediaQuery.textScaler.scale(1);
              //   return MediaQuery(
              //     data: mediaQuery.copyWith(
              //       textScaler: TextScaler.linear(
              //         platformScale * fontSize.scale,
              //       ),
              //     ),
              //     child: child ?? const SizedBox.shrink(),
              //   );
              // },
            );
          },
        );
      },
    );
  }
}
