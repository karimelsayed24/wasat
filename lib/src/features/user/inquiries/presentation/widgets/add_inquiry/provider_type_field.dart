part of '../../imports/add_inquiry_imports.dart';

class _ProviderTypeField extends StatelessWidget {
  const _ProviderTypeField();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.addInquiryProviderTypeLabel,
          textAlign: TextAlign.right,
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.greyDarkActive,
          ),
        ),
        10.szH,
        Container(
          height: 47.h,
          padding: EdgeInsetsDirectional.only(start: 12.w, end: 12.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F8FA),
            border: Border.all(color: const Color(0xFFD9D9D9), width: 0.4),
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Row(
            children: [
              
             
              Text(
                LocaleKeys.addInquiryProviderTypeHint,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.neutral400,
                ),
              ),
               const Spacer(),
              Icon(
                Icons.arrow_drop_down_rounded,
                size: 24.r,
                color: AppColors.neutral600,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
