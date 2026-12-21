import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:mini_shop_app/core/component/cached_network_image/cached_network_image_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';

class ProductDetailsImageGalleryWidget extends StatefulWidget {
  const ProductDetailsImageGalleryWidget({
    super.key,
    required this.images,
    this.thumbnail,
    this.id,
  });

  final List<String> images;
  final String? thumbnail;
  final int? id;

  @override
  State<ProductDetailsImageGalleryWidget> createState() => _ProductDetailsImageGalleryWidgetState();
}

class _ProductDetailsImageGalleryWidgetState extends State<ProductDetailsImageGalleryWidget> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final images = <String>[];
    if (widget.thumbnail?.isNotEmpty ?? false) {
      images.add(widget.thumbnail!);
    }
    for (final image in widget.images) {
      if (image.isNotEmpty && !images.contains(image)) images.add(image);
    }

    if (images.isEmpty) {
      return Container(
        height: 260.h,
        width: double.infinity,
        color: context.colors.tabBackGroundColor,
        alignment: Alignment.center,
        child: Icon(Icons.image_outlined,
            size: 44.w, color: context.colors.textSecondaryColor),
      );
    }

    return SizedBox(
      height: 260.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          CarouselSlider.builder(
            carouselController: _carouselController,
            itemCount: images.length,
            options: CarouselOptions(
              height: 260.h,
              viewportFraction: 1,
              enableInfiniteScroll: images.length > 1,
              onPageChanged: (index, reason) => setState(() => _currentImageIndex = index),
            ),
            itemBuilder: (context, index, realIndex) => Container(
              width: double.infinity,
              color: context.colors.primaryColor.withValues(alpha: 0.08),
              alignment: Alignment.center,
              child: index == 0
                  ? Hero(
                tag: 'product-${widget.id}',
                child: CachedNetworkImageComponent(
                  imageUrl: images[index],
                  width: double.infinity,
                  height: 260.h,
                  fit: BoxFit.contain,
                  aspectRatio: 1,
                      showLoadingIndicator: false,
                ),
              )
                  : CachedNetworkImageComponent(
                      imageUrl: images[index],
                      width: double.infinity,
                      height: 260.h,
                      fit: BoxFit.contain,
                      aspectRatio: 1,
                      showLoadingIndicator: false,
                    ),
            ),
          ),
          if (images.length > 1)
            Padding(
              padding: EdgeInsets.only(bottom: 14.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  images.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    width: _currentImageIndex == index ? 18.w : 7.w,
                    height: 7.h,
                    decoration: BoxDecoration(
                      color: _currentImageIndex == index
                          ? context.colors.primaryColor
                          : context.colors.textSecondaryColor
                              .withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(99.r),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
