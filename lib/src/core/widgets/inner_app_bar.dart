import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/res/assets.gen.dart';
import '../../config/res/config_imports.dart';
import '../../features/user/notifications/presentation/imports/view_imports.dart';
import '../../features/user/search/presentation/screens/search_screen.dart';
import '../extensions/context_extension.dart';
import '../extensions/text_style_extensions.dart';
import '../navigation/navigator.dart';

class InnerAppBar extends StatelessWidget {
  const InnerAppBar({
    super.key,
    this.title,
    this.showNotification = true,
    this.showSearch = false,
    this.onNotificationTap,
    this.onSearchTap,
    this.onBack,
    this.iconColor,
  });

  final String? title;
  final bool showNotification;
  final bool showSearch;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onBack;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (title != null && title!.isNotEmpty)
            Text(
              title!,
              style: context.textStyle.s14.bold.copyWith(color: AppColors.third),
            ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onBack ?? () => Go.back(),
              child: SizedBox(
                width: 24.r,
                height: 24.r,
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 18.r,
                  color:iconColor?? AppColors.neutral800,
                ),
              ),
            ),
          ),
          if (showNotification || showSearch)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showSearch)
                    _CircleIcon(
                      asset: AppAssets.svg.appSvg.search,
                      onTap:
                          onSearchTap ?? () => Go.to(const SearchScreen()),
                    ),
                  if (showSearch && showNotification) SizedBox(width: 8.w),
                  if (showNotification)
                    _CircleIcon(
                      asset: AppAssets.svg.appSvg.notification,
                      onTap: onNotificationTap ??
                          () => Go.to(const NotificationsScreen()),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({required this.asset, required this.onTap});

  final SvgGenImage asset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 32.r,
        height: 32.r,
        decoration: const BoxDecoration(
          color: AppColors.primary50,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: asset.svg(
          colorFilter: const ColorFilter.mode(
            AppColors.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
