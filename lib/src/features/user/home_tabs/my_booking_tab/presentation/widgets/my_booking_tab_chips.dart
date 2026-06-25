part of '../imports/view_imports.dart';

class _MyBookingTabChips extends StatelessWidget {
  const _MyBookingTabChips({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = [
      LocaleKeys.myBookingsTabNew,
      LocaleKeys.myBookingsTabPendingPayment,
      LocaleKeys.myBookingsTabCurrent,
      LocaleKeys.myBookingsTabCompleted,
    ];
    return Container(
      height: 45.h,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0x82E7F1F8),
        border: Border.all(color: AppColors.greyLightHover, width: 1),
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Row(
        children: List.generate(labels.length, (i) {
          final isActive = i == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(i),
              behavior: HitTestBehavior.opaque,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 2.w),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary800 : Colors.transparent,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  labels[i].tr(),
                  style: context.textStyle.s14.regular.copyWith(
                    color: isActive ? AppColors.white : AppColors.greyDarkHover,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
