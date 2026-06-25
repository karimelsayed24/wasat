part of '../../imports/add_inquiry_imports.dart';

class _InquirySuccessSheet extends StatelessWidget {
  const _InquirySuccessSheet();

  static const String _gifPath = 'assets/svg/app_svg/correct.gif';

  static Future<void> show() {
    return showModalBottomSheet<void>(
      context: Go.context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => const _InquirySuccessSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 34.h),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28.r),
          topRight: Radius.circular(28.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 60.h,
            child: Image.asset(_gifPath, fit: BoxFit.contain),
          ),
          18.szH,
          Text(
            LocaleKeys.addInquirySuccessTitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s14.bold.copyWith(
              color: AppColors.secondary700,
            ),
          ),
          16.szH,
          Text(
            LocaleKeys.addInquirySuccessSubtitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.greyDarkHover,
            ),
          ),
        ],
      ),
    );
  }
}
