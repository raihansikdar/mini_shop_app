import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/features/search/model/search_model.dart';
import 'package:mini_shop_app/features/search/views/widgets/search_product_card_widget.dart';

class SearchProductGridWidget extends StatelessWidget {
  const SearchProductGridWidget({super.key, required this.products});

  final List<Products> products;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14.w,
        mainAxisSpacing: 14.h,
        childAspectRatio: 0.68,
      ),
      itemBuilder: (context, index) => SearchProductCardWidget(
        product: products[index],
      ),
    );
  }
}
