import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';

class LocalizationScreen extends StatelessWidget {
  const LocalizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://maps.googleapis.com/maps/api/staticmap?center=Riyadh,SA&zoom=12&size=600x900&scale=2&maptype=roadmap',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(color: Colors.black.withValues(alpha: 0.08)),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(18.w, 8.h, 18.w, 0),
                child: Row(
                  children: [
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Go.back(),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        width: 30.r,
                        height: 30.r,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 14.r,
                          color: AppColors.main,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
              padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 24.h),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Text(
                        LocaleKeys.localizationPickTitle,
                        style: context.textStyle.s14.bold.setMainTextColor,
                      ),
                    ),
                    8.szH,
                    Center(
                      child: Text(
                        LocaleKeys.localizationPickSubtitle,
                        textAlign: TextAlign.center,
                        style: context.textStyle.s11.regular.copyWith(
                          color: AppColors.greyDarkActive,
                        ),
                      ),
                    ),
                    18.szH,
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        LocaleKeys.localizationPickFieldLabel,
                        style: context.textStyle.s12.medium.copyWith(
                          color: AppColors.greyDarkActive,
                        ),
                      ),
                    ),
                    8.szH,
                    Container(
                      height: 44.h,
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.grey1, width: 0.8),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              LocaleKeys.localizationPickFieldHint,
                              textAlign: TextAlign.right,
                              style: context.textStyle.s11.regular.copyWith(
                                color: AppColors.greyDarkActive,
                              ),
                            ),
                          ),
                          Icon(Icons.search, size: 16.r, color: AppColors.neutral400),
                        ],
                      ),
                    ),
                    18.szH,
                    GestureDetector(
                      onTap: () => Go.back(),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        height: 46.h,
                        decoration: BoxDecoration(
                          color: AppColors.main,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          LocaleKeys.localizationConfirmBtn,
                          style: context.textStyle.s14.bold.setWhiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
