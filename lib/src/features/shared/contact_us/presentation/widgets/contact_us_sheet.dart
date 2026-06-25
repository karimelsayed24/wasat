import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/sheets/generic_success_sheet.dart';

class ContactUsSheet extends StatefulWidget {
  const ContactUsSheet({super.key});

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
        child: const ContactUsSheet(),
      ),
    );
  }

  @override
  State<ContactUsSheet> createState() => _ContactUsSheetState();
}

class _ContactUsSheetState extends State<ContactUsSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ctx = context;
    Go.back();
    await GenericSuccessSheet.show(
      ctx,
      title: LocaleKeys.contactUsSuccessTitle,
      description: LocaleKeys.contactUsSuccessDesc,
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
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 20.h),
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
            18.szH,
            Center(
              child: Text(
                LocaleKeys.moreContactUs,
                style: context.textStyle.s14.bold.setPrimaryColor,
              ),
            ),
            22.szH,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                LocaleKeys.messageLabel,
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
                  hintText: LocaleKeys.messageHint,
                  hintStyle: context.textStyle.s12.regular.copyWith(
                    color: AppColors.neutral400,
                  ),
                ),
              ),
            ),
            24.szH,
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
                  LocaleKeys.sendBtn,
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
