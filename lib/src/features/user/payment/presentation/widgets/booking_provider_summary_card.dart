part of '../imports/view_imports.dart';

class BookingProviderSummaryCard extends StatelessWidget {
  const BookingProviderSummaryCard({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppCircular.r12),
            child: SizedBox(
              width: 79.w,
              height: 73.h,
              child: booking.thumbnail != null
                  ? CachedImage(
                      url: booking.thumbnail!,
                      fit: BoxFit.cover,
                      width: 79.w,
                      height: 73.h,
                      borderRadius: BorderRadius.circular(AppCircular.r12),
                      onTap: () {},
                    )
                  : Container(color: AppColors.greyLightActive),
            ),
          ),
          10.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      booking.duration,
                      style: context.textStyle.s12.medium.copyWith(
                        color: AppColors.neutral600,
                      ),
                    ),
                    Text(
                      booking.providerName,
                      style: context.textStyle.s14.bold.copyWith(
                        color: AppColors.secondary800,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${booking.price}',
                        style: context.textStyle.s16.bold.copyWith(
                          color: AppColors.primary700,
                        ),
                      ),
                      4.szW,
                      AppAssets.svg.appSvg.ryal.svg(
                        width: 12.w,
                        height: 13.h,
                        colorFilter: const ColorFilter.mode(
                          AppColors.primary700,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppAssets.svg.appSvg.calendar.svg(width: 14.w, height: 14.h),
                    6.szW,
                    Text(
                      '${LocaleKeys.myBookingsBookingDateLabel.tr()} : ${booking.date}',
                      style: context.textStyle.s12.regular.copyWith(
                        color: AppColors.greyDarkHover,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
