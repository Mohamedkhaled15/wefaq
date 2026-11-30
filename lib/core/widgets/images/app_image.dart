import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import 'image_error_widget.dart';
import 'image_shimmer.dart';

/// Unified image widget: network (cached), SVG, local file and asset.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 0,
    this.isCircle = false,
    this.color,
    this.errorWidget,
    this.placeholder,
    this.fadeInDuration = const Duration(milliseconds: 300),
  });

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;
  final bool isCircle;
  final Color? color;
  final Widget? errorWidget;
  final Widget? placeholder;
  final Duration fadeInDuration;

  @override
  Widget build(BuildContext context) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return _buildError();

    Widget image;
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      image = CachedNetworkImage(
        imageUrl: trimmed,
        width: width,
        height: height,
        fit: fit,
        color: color,
        fadeInDuration: fadeInDuration,
        memCacheWidth: _cacheSize(width),
        memCacheHeight: _cacheSize(height),
        maxHeightDiskCache: 1024,
        maxWidthDiskCache: 1024,
        placeholder:
            (_, _) =>
                placeholder ??
                ImageShimmer(
                  width: width,
                  height: height,
                  borderRadius: borderRadius,
                  isCircle: isCircle,
                ),
        errorWidget: (_, _, _) => _buildError(),
      );
    } else if (trimmed.endsWith('.svg')) {
      image = SvgPicture.asset(
        trimmed,
        width: width,
        height: height,
        fit: fit,
        colorFilter:
            color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
        placeholderBuilder:
            (_) =>
                placeholder ??
                ImageShimmer(
                  width: width,
                  height: height,
                  borderRadius: borderRadius,
                  isCircle: isCircle,
                ),
      );
    } else if (trimmed.startsWith('/') || trimmed.startsWith('file://')) {
      image = Image.file(
        File(trimmed.replaceFirst('file://', '')),
        width: width,
        height: height,
        fit: fit,
        color: color,
        errorBuilder: (_, _, _) => _buildError(),
      );
    } else {
      image = Image.asset(
        trimmed,
        width: width,
        height: height,
        fit: fit,
        color: color,
        errorBuilder: (_, _, _) => _buildError(),
      );
    }

    if (isCircle) return ClipOval(child: image);
    if (borderRadius > 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: image,
      );
    }
    return image;
  }

  Widget _buildError() {
    return errorWidget ??
        ImageErrorWidget(
          width: width,
          height: height,
          borderRadius: borderRadius,
          isCircle: isCircle,
        );
  }

  /// Cache size for a logical dimension, ignoring unbounded constraints.
  static int? _cacheSize(double? value) {
    if (value == null || !value.isFinite || value <= 0) return null;
    return (value * 2).round();
  }

  /// Provider for `CircleAvatar` / `DecorationImage`.
  static ImageProvider provider(String url) {
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return CachedNetworkImageProvider(url);
    }
    return AssetImage(url);
  }
}
