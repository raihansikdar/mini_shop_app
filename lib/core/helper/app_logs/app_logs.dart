import 'dart:developer';

import 'package:flutter/foundation.dart';

class AppLogs {
  AppLogs._();

  static void kLog(String message) {
    if (kDebugMode) {
      log(message);
    }
  }
}
