import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/utility/style/colors/app_colors.dart';
import 'package:mini_shop_app/features/cart/riverpod/cart_provider.dart';

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  static const double deliveryCharge = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartProvider);
    final subtotal = items.fold<double>(0, (sum, item) => sum + item.lineTotal);
    final itemCount = items.fold<int>(0, (sum, item) => sum + item.quantity);
    final total = subtotal + deliveryCharge;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: context.colors.primaryColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Icon(
                    Icons.receipt_long_outlined,
                    color: context.colors.primaryColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order summary', style: Theme.of(context).textTheme.titleLarge),
                    SizedBox(height: 2.h),
                    Text(
                      '$itemCount ${itemCount == 1 ? 'item' : 'items'} in your order',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: context.colors.textSecondaryColor,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 24.h),
            CustomContainerComponent(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              backgroundColor: context.colors.cardColor,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: context.colors.cardBorderColor),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 18.r,
                  offset: Offset(0, 6.h),
                ),
              ],
              child: Column(
                children: [
                  _SummaryRow(label: 'Subtotal', amount: subtotal),
                  SizedBox(height: 14.h),
                  _SummaryRow(
                    label: 'Delivery',
                    amount: deliveryCharge,
                    leadingIcon: Icons.local_shipping_outlined,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: Divider(color: context.colors.cardBorderColor),
                  ),
                  _SummaryRow(label: 'Total', amount: total, isTotal: true),
                ],
              ),
            ),
            const Spacer(),
            SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 40.h,
                child: ElevatedButton.icon(
                  onPressed: items.isEmpty
                      ? null
                      : () {
                          ref.read(cartProvider.notifier).clear();
                          context.go(RoutesPath.orderSuccessScreen);
                        },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Place Order'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.amount,
    this.isTotal = false,
    this.leadingIcon,
  });

  final String label;
  final double amount;
  final bool isTotal;
  final IconData? leadingIcon;

  @override
  Widget build(BuildContext context) {
    final style = isTotal
        ? Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: context.colors.primaryColor,
          )
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, size: 18.w, color: context.colors.textSecondaryColor),
              SizedBox(width: 7.w),
            ],
            Text(label, style: style),
          ],
        ),
        Text('\$${amount.toStringAsFixed(2)}', style: style),
      ],
    );
  }
}
