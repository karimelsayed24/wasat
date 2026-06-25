part of '../../imports/add_inquiry_imports.dart';

class _AddInquiryAppBar extends StatelessWidget {
  const _AddInquiryAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(18.w, 10.h, 18.w, 0),
      child: Row(
        children: [
          Container(
            width: 26.r,
            height: 26.r,
            decoration: const BoxDecoration(
              color: AppColors.secondary50,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.notifications_none_rounded,
                size: 16.r,
                color: AppColors.third,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                LocaleKeys.addInquiryTitle,
                style: context.textStyle.s16.medium.setThirdColor,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Go.back(),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 26.r,
              height: 26.r,
              child: Icon(
                context.isRight
                    ? Icons.arrow_forward_ios_rounded
                    : Icons.arrow_back_ios_rounded,
                size: 18.r,
                color: AppColors.main,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
