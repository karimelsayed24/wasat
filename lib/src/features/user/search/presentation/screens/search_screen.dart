import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    final chips = <_ChipItem>[
      _ChipItem(LocaleKeys.categoryCarCleaning, Icons.directions_car_outlined),
      _ChipItem(LocaleKeys.categoryMaintenance, Icons.settings_outlined),
      _ChipItem(LocaleKeys.categoryEducation, Icons.school_outlined),
      _ChipItem(LocaleKeys.categoryCafe, Icons.local_cafe_outlined),
      _ChipItem(LocaleKeys.categoryCarCleaning, Icons.directions_car_outlined),
      _ChipItem(LocaleKeys.categoryEducation, Icons.school_outlined),
      _ChipItem(LocaleKeys.categoryCafe, Icons.local_cafe_outlined),
    ];
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              12.szH,
              Row(
                children: [
                 GestureDetector(
                    onTap: () => Go.back(),
                    behavior: HitTestBehavior.opaque,
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 18.r,
                      color: AppColors.main,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        LocaleKeys.searchHelperTitle,
                        style: context.textStyle.s14.bold.setPrimaryColor,
                      ),
                    ),
                  ),
                  
                   Container(
                    width: 30.r,
                    height: 30.r,
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: AppColors.primary50,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: AppAssets.svg.appSvg.notification.svg(
                      // width: 14.r,
                      // height: 14.r,
                      color: AppColors.primary,
                    ),
                  
                  ),
                ],
              ),
              18.szH,
              Container(
                height: 44.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.grey1, width: 0.7),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                      Icon(Icons.search, size: 18.r, color: AppColors.greyDarkActive),
                      8.szW,
                    Expanded(
                      child: TextField(
                        textAlign: TextAlign.right,
                        style: context.textStyle.s12.regular,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          hintText: LocaleKeys.homeSearchHint,
                          hintStyle: context.textStyle.s12.regular.copyWith(
                            color: AppColors.greyDarkActive,
                          ),
                        ),
                      ),
                    ),
                    // Icon(Icons.search, size: 18.r, color: AppColors.neutral400),
                  ],
                ),
              ),
              16.szH,
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  for (final c in chips) _SearchChip(item: c),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipItem {
  final String label;
  final IconData icon;
  const _ChipItem(this.label, this.icon);
}

class _SearchChip extends StatelessWidget {
  const _SearchChip({required this.item});
  final _ChipItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.neutral50,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(item.icon, size: 14.r, color: AppColors.greyDarkActive),
          4.szW,
          Text(
            item.label,
            style: context.textStyle.s11.medium.copyWith(
              color: AppColors.greyDarkActive,
            ),
          ),
        ],
      ),
    );
  }
}
