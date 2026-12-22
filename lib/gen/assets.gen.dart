// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// Directory path: assets/fonts/inter
  $AssetsFontsInterGen get inter => const $AssetsFontsInterGen();
}

class $AssetsGifGen {
  const $AssetsGifGen();

  /// File path: assets/gif/exit.gif
  AssetGenImage get exit => const AssetGenImage('assets/gif/exit.gif');

  /// List of all assets
  List<AssetGenImage> get values => [exit];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/chair_1.webp
  AssetGenImage get chair1 => const AssetGenImage('assets/images/chair_1.webp');

  /// File path: assets/images/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.png');

  /// File path: assets/images/mack_up.webp
  AssetGenImage get mackUp => const AssetGenImage('assets/images/mack_up.webp');

  /// File path: assets/images/perfume.webp
  AssetGenImage get perfume =>
      const AssetGenImage('assets/images/perfume.webp');

  /// List of all assets
  List<AssetGenImage> get values => [chair1, logo, mackUp, perfume];
}

class $AssetsFontsInterGen {
  const $AssetsFontsInterGen();

  /// File path: assets/fonts/inter/Inter_18pt-ExtraBold.ttf
  String get inter18ptExtraBold =>
      'assets/fonts/inter/Inter_18pt-ExtraBold.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-Bold.ttf
  String get inter28ptBold => 'assets/fonts/inter/Inter_28pt-Bold.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-ExtraLight.ttf
  String get inter28ptExtraLight =>
      'assets/fonts/inter/Inter_28pt-ExtraLight.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-Light.ttf
  String get inter28ptLight => 'assets/fonts/inter/Inter_28pt-Light.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-Medium.ttf
  String get inter28ptMedium => 'assets/fonts/inter/Inter_28pt-Medium.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-Regular.ttf
  String get inter28ptRegular => 'assets/fonts/inter/Inter_28pt-Regular.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-SemiBold.ttf
  String get inter28ptSemiBold => 'assets/fonts/inter/Inter_28pt-SemiBold.ttf';

  /// File path: assets/fonts/inter/Inter_28pt-Thin.ttf
  String get inter28ptThin => 'assets/fonts/inter/Inter_28pt-Thin.ttf';

  /// List of all assets
  List<String> get values => [
    inter18ptExtraBold,
    inter28ptBold,
    inter28ptExtraLight,
    inter28ptLight,
    inter28ptMedium,
    inter28ptRegular,
    inter28ptSemiBold,
    inter28ptThin,
  ];
}

abstract final class Assets {
  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsGifGen gif = $AssetsGifGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
