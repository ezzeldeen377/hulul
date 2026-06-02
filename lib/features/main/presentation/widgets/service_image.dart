import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ServiceImage extends StatefulWidget {
  const ServiceImage({
    super.key,
    required this.service,
    this.parentName,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final ServiceModel service;
  final String? parentName;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  State<ServiceImage> createState() => _ServiceImageState();
}

class _ServiceImageState extends State<ServiceImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _translateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _translateAnimation = Tween<double>(begin: 0, end: -4.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String fallbackIcon = _getFallbackIcon();

    Widget buildPlaceholder() {
      return Center(
        child: SvgPicture.asset(
          fallbackIcon,
          width: 50.w,
          height: 50.h,
        ),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _translateAnimation.value),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          ),
        );
      },
      child: SizedBox(
        width: widget.width ?? double.infinity,
        height: widget.height ?? double.infinity,
        child:
            widget.service.image != null && widget.service.image!.isNotEmpty
                ? (widget.service.image!.endsWith('.svg')
                    ? Skeleton.ignore(
                      child: Center(
                        child: SvgPicture.network(
                          widget.service.image!,
                          fit: widget.fit,
                          width: 50.w,
                          height: 50.h,
                          placeholderBuilder: (_) => buildPlaceholder(),
                        ),
                      ),
                    )
                    : Skeleton.ignore(
                      child: Center(
                        child: CachedNetworkImage(
                          imageUrl: widget.service.image!,
                          fit: widget.fit,
                          width: 50.w,
                          height: 50.h,
                          errorWidget:
                              (context, error, stackTrace) =>
                                  buildPlaceholder(),
                          placeholder:
                              (context, url) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                        ),
                      ),
                    ))
                : Skeleton.ignore(
                  child: buildPlaceholder(),
                ),
      ),
    );
  }

  String _getFallbackIcon() {
    // Check service name first
    if (widget.service.nameAr.contains('صيانة')) {
      return AppIcons.repair;
    } else if (widget.service.nameAr.contains('نظافة')) {
      return AppIcons.clean;
    }

    // If it's a child and has parentName, check parentName for fallback
    if (widget.parentName != null) {
      if (widget.parentName!.contains('صيانة')) {
        return AppIcons.repair;
      } else if (widget.parentName!.contains('نظافة')) {
        return AppIcons.clean;
      }
    }

    // Fallback to service.icon (from API) if available,
    // otherwise use the defined default icon asset based on ID,
    // and finally AppIcons.more as a catch-all.
    return widget.service.icon ?? widget.service.defaultIconAsset;
  }
}
