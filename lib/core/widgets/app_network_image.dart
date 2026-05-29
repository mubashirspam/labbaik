import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_colors.dart';

/// Global cached network image widget with shimmer loading and error fallback.
///
/// Usage:
///   AppNetworkImage(url: 'https://...', width: 100.w, height: 100.h)
///   AppNetworkImage(url: url, fit: BoxFit.cover, borderRadius: BorderRadius.circular(8.r))
class AppNetworkImage extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final IconData errorIcon;
  final Color? errorIconColor;
  final Color? backgroundColor;
  final Color? shimmerBaseColor;
  final Color? shimmerHighlightColor;

  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.errorIcon = Icons.broken_image_rounded,
    this.errorIconColor,
    this.backgroundColor,
    this.shimmerBaseColor,
    this.shimmerHighlightColor,
  });

  @override
  Widget build(BuildContext context) {
    final Widget image = _buildImage();
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }

  Widget _buildImage() {
    final effectiveUrl = url ?? '';

    if (effectiveUrl.isEmpty) {
      return _ErrorPlaceholder(
        width: width,
        height: height,
        icon: errorIcon,
        iconColor: errorIconColor,
        backgroundColor: backgroundColor,
      );
    }

    return CachedNetworkImage(
      imageUrl: effectiveUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => _ShimmerPlaceholder(
        width: width,
        height: height,
        baseColor: shimmerBaseColor,
        highlightColor: shimmerHighlightColor,
      ),
      errorWidget: (context, url, error) => _ErrorPlaceholder(
        width: width,
        height: height,
        icon: errorIcon,
        iconColor: errorIconColor,
        backgroundColor: backgroundColor,
      ),
    );
  }
}

class _ShimmerPlaceholder extends StatelessWidget {
  final double? width;
  final double? height;
  final Color? baseColor;
  final Color? highlightColor;

  const _ShimmerPlaceholder({
    this.width,
    this.height,
    this.baseColor,
    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor ?? AppColors.surface,
      highlightColor: highlightColor ?? const Color(0xFFE8E8E8),
      child: Container(
        width: width,
        height: height,
        color: AppColors.surface,
      ),
    );
  }
}

class _ErrorPlaceholder extends StatelessWidget {
  final double? width;
  final double? height;
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;

  const _ErrorPlaceholder({
    this.width,
    this.height,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: backgroundColor ?? AppColors.surface,
      child: Center(
        child: Icon(
          icon,
          color: iconColor ?? AppColors.textHint,
          size: 28.sp,
        ),
      ),
    );
  }
}
