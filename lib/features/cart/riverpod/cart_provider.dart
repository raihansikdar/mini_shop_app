import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/core/local_storage/local_storage.dart';
import 'package:mini_shop_app/features/cart/model/cart_item.dart';
import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super(LocalStorage.cartItems);

  void _save() {
    LocalStorage.setCartItems(state);
  }

  int get itemCount => state.fold(0, (sum, item) => sum + item.quantity);

  double get total => state.fold(0, (sum, item) => sum + item.lineTotal);

  void add(ProductDetailsModel product, {int quantity = 1}) {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      final updated = [...state];
      updated[index] = updated[index].copyWith(quantity: quantity);
      state = updated;
    } else {
      state = [...state, CartItem(product: product, quantity: quantity)];
    }
    _save();
  }

  void setQuantity(int productId, int quantity) {
    if (quantity < 1) {
      remove(productId);
      return;
    }
    state = [
      for (final item in state)
        if (item.product.id == productId) item.copyWith(quantity: quantity) else item,
    ];
    _save();
  }

  void remove(int productId) {
    state = state.where((item) => item.product.id != productId).toList();
    _save();
  }

  void clear() {
    state = const [];
    _save();
  }
}
