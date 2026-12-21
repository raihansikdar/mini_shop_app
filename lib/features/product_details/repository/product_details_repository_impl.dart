// import 'package:mini_shop_app/core/api_end_points/api_end_points.dart';
// import 'package:mini_shop_app/core/exception/app_exception.dart';
// import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
// import 'package:mini_shop_app/core/services/network_services/network_caller.dart';
// import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';
//
// import '../../../core/constant/app_constant.dart';
// import 'product_details_repository.dart';
//
// class ProductDetailsRepositoryImpl implements ProductDetailsRepository {
//   @override
//   Future<ProductDetailsModel> getProductDetails({required int id}) async{
//     try{
//       final response = await NetworkCaller.get(url: ApiEndPoint.productsUrl,enableLog: AppConstant.isEnable);
//       if(response.isSuccess){
//         final data = response.body as Map<String, dynamic>;
//         return ProductDetailsModel.map((json) => FaqModel.fromJson(json)).toList();
//
//         return ProductDetailsModel.fromJson(data);
//       }else{
//         throw AppException(response.errorMessage ?? "Failed to  fetch product data");
//       }
//     }catch(error,stackTrace){
//       AppLogs.kLog('Error in product api : $error');
//       AppLogs.kLog('StackTrace of product : $stackTrace');
//       if (error is AppException) rethrow;
//       throw AppException(error.toString());
//     }
//   }
// }
