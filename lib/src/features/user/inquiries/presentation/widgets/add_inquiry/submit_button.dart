part of '../../imports/add_inquiry_imports.dart';

class _SubmitButton extends StatelessWidget {
  const _SubmitButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await _InquirySuccessSheet.show();
        Go.back();
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 45.h,
        decoration: BoxDecoration(
          color: AppColors.primary800,
          borderRadius: BorderRadius.circular(7.r),
        ),
        alignment: Alignment.center,
        child: Text(
          LocaleKeys.addInquirySubmit,
          style: context.textStyle.s14.medium.setWhiteColor,
        ),
      ),
    );
  }
}
