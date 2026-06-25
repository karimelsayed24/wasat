part of '../../imports/add_inquiry_imports.dart';

class _InquiryDescriptionField extends StatelessWidget {
  const _InquiryDescriptionField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.addInquiryDescriptionLabel,
          textAlign: TextAlign.right,
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.greyDarker,
          ),
        ),
        9.szH,
        Container(
          height: 76.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFCCCCCC), width: 0.8),
            borderRadius: BorderRadius.circular(7.r),
          ),
          child: TextField(
            controller: controller,
            maxLines: null,
            expands: true,
            textAlign: TextAlign.right,
            textAlignVertical: TextAlignVertical.top,
            style: context.textStyle.s12.regular.copyWith(
              color: AppColors.greyDarker,
            ),
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              hintText: LocaleKeys.addInquiryDescriptionHint,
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
