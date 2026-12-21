import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/features/category/model/category_model.dart';

class CategoryListWidget extends StatelessWidget {
  const CategoryListWidget({
    super.key,
    this.category,
    this.name,
    this.isSelected = false,
    this.onTap,
  });

  final CategoryListModel? category;
  final String? name;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainerComponent(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 0.h),
        borderRadius: BorderRadius.circular(12.r),
        backgroundColor: isSelected
            ? context.colors.primaryColor
            : context.colors.cardColor,
        border: Border.all(color: context.colors.cardBorderColor),
        child: Center(
          child: CustomText(
            text: name ?? category?.name ?? category?.slug ?? '',
            fontSize: 14.sp,
            color: isSelected ? Colors.white : context.colors.textPrimaryColor,
          ),
        ),
      ),
    );
  }
}
