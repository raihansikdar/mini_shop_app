import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/features/category/model/category_model.dart';

class CategoryListWidget extends StatelessWidget {
  const CategoryListWidget({super.key, this.category, this.name});

  final CategoryListModel? category;
  final String? name;

  @override
  Widget build(BuildContext context) {
    return CustomContainerComponent(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 0.h),
      borderRadius: BorderRadius.circular(12.r),
      backgroundColor: context.colors.cardColor,
      border: Border.all(color: context.colors.cardBorderColor),
      child: Center(
        child: CustomText(
          text: name ?? category?.name ?? category?.slug ?? '',
          fontSize: 14.sp,
          color: context.colors.textPrimaryColor,
        ),
      ),
    );
  }
}
