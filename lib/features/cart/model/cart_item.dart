import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final ProductDetailsModel product;
  final int quantity;

  double get unitPrice {
    final price = product.price ?? 0;
    final discount = product.discountPercentage ?? 0;
    return price * (1 - discount / 100);
  }

  double get lineTotal => unitPrice * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
      );
}
