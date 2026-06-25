part of '../imports/view_imports.dart';

class _AddBookingHeader extends StatelessWidget {
  const _AddBookingHeader({required this.onFilterTap});

  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(31.w, 10.h, 31.w, 10.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Go.back(),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 24.r,
              height: 24.r,
              child: Icon(
                context.isRight
                    ? Icons.arrow_forward_ios_rounded
                    : Icons.arrow_back_ios_rounded,
                size: 18.r,
                color: AppColors.third,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                LocaleKeys.myBookingsTitle,
                style: context.textStyle.s14.medium.copyWith(
                  color: AppColors.third,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: onFilterTap,
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 23.r,
              height: 23.r,
              child: Icon(
                Icons.tune_rounded,
                size: 20.r,
                color: AppColors.third,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
