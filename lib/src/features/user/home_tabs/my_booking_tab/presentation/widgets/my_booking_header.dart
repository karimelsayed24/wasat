part of '../imports/view_imports.dart';

class _MyBookingHeader extends StatelessWidget {
  const _MyBookingHeader({required this.onFilterTap});

  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(31.w, 10.h, 31.w, 0),
      child: Column(
        children: [
          Row(
            children: [
             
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
                child: AppAssets.svg.appSvg.filterIcon.svg(
                
                ),
              ),
            ],
          ),
          12.szH,
          Text(
            LocaleKeys.myBookingsSubtitle,
            style: context.textStyle.s14.regular.copyWith(
              color: AppColors.neutral700,
            ),
          ),
        ],
      ),
    );
  }
}
