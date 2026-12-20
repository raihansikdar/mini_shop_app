import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';


class InternetConnectivityService {
  InternetConnectivityService._();

  static final InternetConnectivityService instance = InternetConnectivityService._();

  final GlobalKey<ScaffoldMessengerState> globalKey = GlobalKey<ScaffoldMessengerState>();

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  Future<void> checkInitialInternetConnection() async {
    final result = await Connectivity().checkConnectivity();
    _handleState(result);
  }

  void checkInternetConnectivityStatus() {
    _subscription = Connectivity().onConnectivityChanged.listen(_handleState);
  }

  void dispose() {
    _subscription?.cancel();
  }

  void _handleState(List<ConnectivityResult> result) {
    if (result.contains(ConnectivityResult.none)) {
      noInternetSnackBar();
    } else {
      globalKey.currentState?.hideCurrentSnackBar();
    }
  }

  void noInternetSnackBar() {
    globalKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.wifi_off, color: Colors.white),
              SizedBox(width: 10),
              Text("No Internet Connection",style: TextStyle(color: Colors.white),),
            ],
          ),
          backgroundColor: Colors.black,
          duration: const Duration(days: 1), // Stays until internet returns
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          margin: EdgeInsets.only(bottom: 16, left: 16, right: 16),
          action: SnackBarAction(
            label: "DISMISS",
            textColor: Colors.white,
            //  onPressed: checkInitialInternetConnection,
            onPressed: (){
              globalKey.currentState?.hideCurrentSnackBar();
            },
          ),
        ),
      );
  }
}