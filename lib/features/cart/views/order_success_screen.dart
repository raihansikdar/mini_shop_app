import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/core/component/custom_button/custom_button_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(28.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 92.w,
                  height: 92.w,
                  decoration: BoxDecoration(
                    color: context.colors.primaryColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    size: 52.w,
                    color: context.colors.primaryColor,
                  ),
                ),
                SizedBox(height: 22.h),
                Text(
                  'Order placed!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Thanks for your order. We’re getting it ready.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: context.colors.textSecondaryColor,
                      ),
                ),
                SizedBox(height: 28.h),
                SizedBox(
                  width: double.infinity,
                  height: 35.h,
                  child: CustomButtonComponent(
                    onTap: () => context.go(RoutesPath.homeScreen),
                     text: 'Continue shopping',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
