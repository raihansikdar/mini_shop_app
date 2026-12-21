import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/home/model/products_model.dart';
import 'package:mini_shop_app/features/home/repository/products_repository.dart';

class ProductsNotifier extends StateNotifier<AsyncValue<List<Products>>>{
  final ProductsRepository _productsRepository;
  ProductsNotifier(this._productsRepository) : super(const AsyncLoading()){
    getProductsList();
  }

  Future<void>getProductsList() async{
    state = const AsyncLoading();
    try{
      final response = await _productsRepository.getProducts();
      state = AsyncData(response);
    }catch(e,stackTrace){
      state = AsyncError(e, stackTrace);
    }
  }

}