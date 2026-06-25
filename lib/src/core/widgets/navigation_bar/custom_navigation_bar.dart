import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/res/config_imports.dart';
import 'animated_button.dart';
import 'navigation_bar_entity.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onTabChange,
  });

  final List<NavigationBarEntity> tabs;
  final int selectedIndex;
  final ValueChanged<int>? onTabChange;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.main,
            borderRadius: BorderRadius.circular(36.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < tabs.length; i++)
                AnimatedButton(
                  icon: tabs[i].icon,
                  text: Text(tabs[i].text),
                  active: i == selectedIndex,
                  color: AppColors.white,
                  onPressed: () => onTabChange?.call(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
