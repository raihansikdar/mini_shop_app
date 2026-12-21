import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';


class CachedNetworkImageComponent extends StatelessWidget {
  const CachedNetworkImageComponent({
    super.key,
    required this.imageUrl,
    this.aspectRatio,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.showLoadingIndicator = true,
  });

  final String imageUrl;
  final double? aspectRatio;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final bool showLoadingIndicator;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: AspectRatio(
        aspectRatio: aspectRatio ?? 16/9,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: width,
          height: height,
          fit: fit,
          placeholder: (context, url) => CustomContainerComponent(
            width: width,
            height: height,
            backgroundColor: context.colors.tabBackGroundColor,
            alignment: Alignment.center,
          //  child: CustomLoaderComponent(size: 28.w),
            child: showLoadingIndicator ? CircularProgressIndicator() : null,
          ),
          errorWidget: (context, url, error) => AspectRatio(
            aspectRatio: aspectRatio ?? 16/9,
            child: CustomContainerComponent(
              width: width,
              height: height,
              backgroundColor: context.colors.tabBackGroundColor,
              alignment: Alignment.center,
              // child: Padding(
              //   padding:  EdgeInsets.all(16.w),
              //   child: Image.asset(Assets.image.logo.path,fit: BoxFit.contain,opacity: const AlwaysStoppedAnimation(0.15),),
              // ),
              child: Icon(
                Icons.image_not_supported_outlined,
                size: 34.w,
                color: context.colors.textSecondaryColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
