part of '../../imports/add_inquiry_imports.dart';

class _InquiryTitleField extends StatelessWidget {
  const _InquiryTitleField({required this.controller, this.numbered = false});

  final TextEditingController controller;
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          numbered
              ? '1- ${LocaleKeys.addInquiryTitleLabel}'
              : LocaleKeys.addInquiryTitleLabel,
          textAlign: TextAlign.right,
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.greyDarker,
          ),
        ),
        9.szH,
        Container(
          height: 44.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFCCCCCC), width: 0.8),
            borderRadius: BorderRadius.circular(7.r),
          ),
          child: TextField(
            controller: controller,
            textAlign: TextAlign.right,
            style: context.textStyle.s12.regular.copyWith(
              color: AppColors.greyDarker,
            ),
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 13.h),
              hintText: LocaleKeys.addInquiryTitleHint,
              hintStyle: context.textStyle.s10.semiBold.copyWith(
                color: AppColors.greyDark,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
