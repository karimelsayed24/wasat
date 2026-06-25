import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';

class ReportSheet extends StatefulWidget {
  const ReportSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: const ReportSheet(),
      ),
    );
  }

  @override
  State<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<ReportSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    Go.back();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 18.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 50.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey1,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            16.szH,
            Center(
              child: Text(
                LocaleKeys.reportSheetTitle,
                style: context.textStyle.s14.bold.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
            10.szH,
            Center(
              child: Text(
                LocaleKeys.reportSheetDesc,
                textAlign: TextAlign.center,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            18.szH,
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                LocaleKeys.reportSheetLabel,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            8.szH,
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.grey1, width: 0.8),
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: _controller,
                maxLines: 4,
                textAlign: TextAlign.right,
                style: context.textStyle.s12.regular,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  hintText: LocaleKeys.reportSheetHint,
                  hintStyle: context.textStyle.s12.regular.copyWith(
                    color: AppColors.neutral400,
                  ),
                ),
              ),
            ),
            18.szH,
            GestureDetector(
              onTap: _submit,
              behavior: HitTestBehavior.opaque,
              child: Container(
                height: 46.h,
                decoration: BoxDecoration(
                  color: AppColors.main,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.sendButton,
                  style: context.textStyle.s14.bold.setWhiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
