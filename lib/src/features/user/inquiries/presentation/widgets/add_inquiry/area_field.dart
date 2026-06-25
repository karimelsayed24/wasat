part of '../../imports/add_inquiry_imports.dart';

class _AreaField extends StatelessWidget {
  const _AreaField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.addInquiryOrSpecifyArea,
          textAlign: TextAlign.right,
          style: context.textStyle.s11.medium.copyWith(
            color: AppColors.primary800,
          ),
        ),
        12.szH,
        Container(
          height: 36.h,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.greyNormal, width: 0.6),
            borderRadius: BorderRadius.circular(7.r),
          ),
          child: Row(
            children: [
               Icon(
                Icons.location_on_outlined,
                size: 16.r,
                color: AppColors.primary800,
              ),
               7.szW,
              Expanded(
                child: TextField(
                  controller: controller,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s10.regular.copyWith(
                    color: AppColors.greyDarker,
                  ),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: LocaleKeys.addInquiryCityHint,
                    hintStyle: context.textStyle.s10.regular.copyWith(
                      color: AppColors.greyDarkHover,
                    ),
                  ),
                ),
              ),
             
             
            ],
          ),
        ),
      ],
    );
  }
}
