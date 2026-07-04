// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/Vector.png
  AssetGenImage get vector => const AssetGenImage('assets/icons/Vector.png');

  /// File path: assets/icons/clear.png
  AssetGenImage get clear => const AssetGenImage('assets/icons/clear.png');

  /// File path: assets/icons/clouds.png
  AssetGenImage get clouds => const AssetGenImage('assets/icons/clouds.png');

  /// File path: assets/icons/cloudy.png
  AssetGenImage get cloudy => const AssetGenImage('assets/icons/cloudy.png');

  /// File path: assets/icons/fog.png
  AssetGenImage get fog => const AssetGenImage('assets/icons/fog.png');

  /// File path: assets/icons/heavycloudy.png
  AssetGenImage get heavycloudy =>
      const AssetGenImage('assets/icons/heavycloudy.png');

  /// File path: assets/icons/heavyrain.png
  AssetGenImage get heavyrain =>
      const AssetGenImage('assets/icons/heavyrain.png');

  /// File path: assets/icons/humidity.png
  AssetGenImage get humidity =>
      const AssetGenImage('assets/icons/humidity.png');

  /// File path: assets/icons/humidity1.png
  AssetGenImage get humidity1 =>
      const AssetGenImage('assets/icons/humidity1.png');

  /// File path: assets/icons/lightdrizzle.png
  AssetGenImage get lightdrizzle =>
      const AssetGenImage('assets/icons/lightdrizzle.png');

  /// File path: assets/icons/lightrain.png
  AssetGenImage get lightrain =>
      const AssetGenImage('assets/icons/lightrain.png');

  /// File path: assets/icons/location.png
  AssetGenImage get location =>
      const AssetGenImage('assets/icons/location.png');

  /// File path: assets/icons/mist.png
  AssetGenImage get mist => const AssetGenImage('assets/icons/mist.png');

  /// File path: assets/icons/moderateorheavyrainshower.png
  AssetGenImage get moderateorheavyrainshower =>
      const AssetGenImage('assets/icons/moderateorheavyrainshower.png');

  /// File path: assets/icons/moderaterain.png
  AssetGenImage get moderaterain =>
      const AssetGenImage('assets/icons/moderaterain.png');

  /// File path: assets/icons/overcast.png
  AssetGenImage get overcast =>
      const AssetGenImage('assets/icons/overcast.png');

  /// File path: assets/icons/partlycloudy.png
  AssetGenImage get partlycloudy =>
      const AssetGenImage('assets/icons/partlycloudy.png');

  /// File path: assets/icons/patchylightrainwiththunder.png
  AssetGenImage get patchylightrainwiththunder =>
      const AssetGenImage('assets/icons/patchylightrainwiththunder.png');

  /// File path: assets/icons/patchyrainpossible.png
  AssetGenImage get patchyrainpossible =>
      const AssetGenImage('assets/icons/patchyrainpossible.png');

  /// File path: assets/icons/sunny.png
  AssetGenImage get sunny => const AssetGenImage('assets/icons/sunny.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    vector,
    clear,
    clouds,
    cloudy,
    fog,
    heavycloudy,
    heavyrain,
    humidity,
    humidity1,
    lightdrizzle,
    lightrain,
    location,
    mist,
    moderateorheavyrainshower,
    moderaterain,
    overcast,
    partlycloudy,
    patchylightrainwiththunder,
    patchyrainpossible,
    sunny,
  ];

  get $nameIcon => null;
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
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
