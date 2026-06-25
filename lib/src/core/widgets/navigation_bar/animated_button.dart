import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../config/res/config_imports.dart';
import '../../extensions/text_style_extensions.dart';

class AnimatedButton extends StatelessWidget {
  const AnimatedButton({
    super.key,
    required this.icon,
    required this.text,
    required this.active,
    required this.onPressed,
    required this.color,
  });

  final String icon;
  final Text text;
  final bool active;
  final VoidCallback onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: active ? 14.w : 8.w,
          vertical: 8.h,
        ),
        decoration: BoxDecoration(
          color: active ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(28.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              icon,
              width: 20.r,
              height: 20.r,
              colorFilter: ColorFilter.mode(
                active ? AppColors.main : AppColors.white,
                BlendMode.srcIn,
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOut,
              child: active
                  ? Padding(
                      padding: EdgeInsetsDirectional.only(start: 6.w),
                      child: Text(
                        text.data ?? '',
                        style: const TextStyle().setMainTextColor.s13.medium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
