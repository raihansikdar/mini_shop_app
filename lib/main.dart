import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/app/application.dart';
import 'package:mini_shop_app/core/local_storage/local_storage.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);

  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  await LocalStorage.getThemeMode();
  await LocalStorage.getCartItems();


  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      // Status bar
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,

      // Navigation bar
      systemNavigationBarColor: Color(0xFF0D1210),
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Color(0xFF0D1210),

      // Disable Android navigation bar contrast scrim
      systemNavigationBarContrastEnforced: false,
    ),

  );

  runApp(ProviderScope(child: const MiniShopApp()));
}
