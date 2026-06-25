
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../config/res/config_imports.dart';

class HomeHeaderIconButton extends StatelessWidget {
  const HomeHeaderIconButton({super.key, 
    required this.icon,
    this.badgeCount,
    this.onTap,
  });

  final Widget icon;
  final int? badgeCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // icon,
          Container(
            width: 32.r,
            height: 35.r,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: icon,
          ),
          if (badgeCount != null)
            PositionedDirectional(
              top: -2.r,
              end: -2.r,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.r, vertical: 1.r),
                decoration: const BoxDecoration(
                  color: Color(0xff80A8ED),
                  shape: BoxShape.circle,
                ),
                constraints: BoxConstraints(minWidth: 14.r, minHeight: 14.r),
                alignment: Alignment.center,
                child: Text(
                  '$badgeCount',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFFF6F4EE),
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
