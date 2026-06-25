import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';

class BookingSuccessSheet extends StatelessWidget {
  const BookingSuccessSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => const BookingSuccessSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 14.h, 24.w, 28.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.grey1,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            22.szH,
            Text(
              LocaleKeys.bookingSuccessSheetTitle,
              textAlign: TextAlign.center,
              style: context.textStyle.s14.bold.setPrimaryColor,
            ),
            12.szH,
            Text(
              LocaleKeys.bookingSuccessSheetDesc,
              textAlign: TextAlign.center,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.greyDarkActive,
              ),
            ),
            6.szH,
          ],
        ),
      ),
    );
  }
}
