part of '../../imports/add_inquiry_imports.dart';

class _AttachmentsField extends StatelessWidget {
  const _AttachmentsField();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.addInquiryAttachmentsLabel,
          textAlign: TextAlign.right,
          style: context.textStyle.s12.regular.copyWith(
            color: AppColors.greyDarkHover,
          ),
        ),
        8.szH,
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {},
          child: Container(
            height: 43.h,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              border: Border.all(color: AppColors.greyNormal, width: 0.6),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  LocaleKeys.addInquiryAttachmentsBtn,
                  style: context.textStyle.s14.regular.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
                8.szW,
                AppAssets.svg.appSvg.upFile.svg(
                
                ),
                
              ],
            ),
          ),
        ),
      ],
    );
  }
}
