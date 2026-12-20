import 'package:mini_shop_app/core/exception/app_exception.dart';

class NoInternetException extends AppException {
  NoInternetException() : super("Internet connection lost");
}