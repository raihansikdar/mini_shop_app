import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/cached_network_image/cached_network_image_component.dart';
import 'package:mini_shop_app/core/component/custom_stepper/custom_stepper.dart';
import 'package:mini_shop_app/features/cart/riverpod/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartProvider);
    final cart = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Your cart')),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.all(16.w),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final product = item.product;
                      return Card(
                        child: Padding(
                          padding: EdgeInsets.all(12.w),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 72.w,
                                height: 72.w,
                                child: product.thumbnail?.isNotEmpty == true
                                    ? CachedNetworkImageComponent(
                                        imageUrl: product.thumbnail!,
                                        width: 72.w,
                                        height: 72.w,
                                        aspectRatio: 1,
                                        fit: BoxFit.contain,
                                        showLoadingIndicator: false,
                                      )
                                    : const Icon(Icons.image_outlined),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title ?? 'Product',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      '\$${item.lineTotal.toStringAsFixed(2)}',
                                      style: Theme.of(context).textTheme.titleMedium,
                                    ),
                                    CustomStepper(
                                      key: ValueKey(product.id),
                                      lowerLimit: 1,
                                      upperLimit: (product.stock ?? 999)
                                          .clamp(item.quantity, 999)
                                          .toInt(),
                                      stepValue: 1,
                                      value: item.quantity,
                                      onChange: (value) =>
                                          cart.setQuantity(product.id!, value),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Remove item',
                                onPressed: () => cart.remove(product.id!),
                                icon: const Icon(Icons.delete_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Grand total'),
                        Text(
                          '\$${cart.total.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
