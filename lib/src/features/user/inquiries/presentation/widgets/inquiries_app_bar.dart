part of '../imports/view_imports.dart';

class _InquiriesAppBar extends StatelessWidget {
  const _InquiriesAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(18.w, 10.h, 18.w, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Go.back(),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 26.r,
              height: 26.r,
              child: Icon(
                context.isRight
                    ? Icons.arrow_back_ios_rounded
                    : Icons.arrow_forward_ios_rounded,
                size: 18.r,
                color: AppColors.main,
              ),
            ),
          ),
          const Spacer(),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LocaleKeys.inquiriesTitle,
                style: context.textStyle.s14.medium.setThirdColor,
              ),
              4.szH,
              Text(
                LocaleKeys.inquiriesSubtitle,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.neutral700,
                ),
              ),
            ],
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
