import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';

class InternetConnectivityChecker {
  static Future<void> internetConnectivityCheck() async {
    final connectivity = Connectivity();

    final List<ConnectivityResult> connectivityResult = await connectivity.checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      throw NoInternetException();
    }
  }
}