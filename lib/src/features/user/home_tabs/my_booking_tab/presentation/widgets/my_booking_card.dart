part of '../imports/view_imports.dart';

class _MyBookingCard extends StatelessWidget {
  const _MyBookingCard({required this.booking});

  final BookingEntity booking;

  void _openDetails() => Go.to(BookingDetailsScreen(booking: booking));

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openDetails,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(AppPadding.pW12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BookingThumbnail(
                  thumbnail: booking.thumbnail,
                  onTap: _openDetails,
                ),
                12.szW,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              booking.providerName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyle.s14.bold.setMainTextColor,
                            ),
                          ),
                          8.szW,
                          _BookingStatusChip(status: booking.status),
                        ],
                      ),
                      8.szH,
                      Row(
                        children: [
                          Text(
                            '${booking.price}',
                            style: context.textStyle.s16.bold.copyWith(
                              color: AppColors.primary600,
                            ),
                          ),
                          2.szW,
                          AppAssets.svg.appSvg.ryal.svg(
                            width: 12.w,
                            height: 13.h,
                            colorFilter: const ColorFilter.mode(
                              AppColors.primary600,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                      6.szH,
                      Row(
                        children: [
                          AppAssets.svg.appSvg.calendar.svg(
                            width: 14.w,
                            height: 14.h,
                            colorFilter: const ColorFilter.mode(
                              AppColors.greyDarkHover,
                              BlendMode.srcIn,
                            ),
                          ),
                          6.szW,
                          Flexible(
                            child: Text(
                              '${LocaleKeys.myBookingsBookingDateLabel.tr()} : ${booking.date}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyle.s12.regular.copyWith(
                                color: AppColors.greyDarkHover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (booking.status.showsProgress) ...[
              12.szH,
              _BookingProgressBar(
                percent: booking.progressPercent,
                color: booking.status.accentColor,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BookingThumbnail extends StatelessWidget {
  const _BookingThumbnail({required this.thumbnail, required this.onTap});

  final String? thumbnail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppCircular.r12);
    if (thumbnail == null) {
      return Container(
        width: 76.w,
        height: 76.h,
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: radius,
        ),
        child: Center(
          child: AppAssets.svg.appSvg.calendar.svg(
            width: 26.w,
            height: 26.h,
            colorFilter: const ColorFilter.mode(
              AppColors.primary300,
              BlendMode.srcIn,
            ),
          ),
        ),
      );
    }
    return CachedImage(
      url: thumbnail!,
      width: 76.w,
      height: 76.h,
      fit: BoxFit.cover,
      borderRadius: radius,
      onTap: onTap,
    );
  }
}

class _BookingStatusChip extends StatelessWidget {
  const _BookingStatusChip({required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 10.w,
        vertical: 4.h,
      ),
      decoration: BoxDecoration(
        color: status.softColor,
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Text(
        status.labelKey.tr(),
        style: context.textStyle.s11.medium.copyWith(color: status.accentColor),
      ),
    );
  }
}

class _BookingProgressBar extends StatelessWidget {
  const _BookingProgressBar({required this.percent, required this.color});

  final int percent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final value = (percent.clamp(0, 100)) / 100;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              LocaleKeys.myBookingsProgressDone.tr(),
              style: context.textStyle.s11.regular.copyWith(
                color: AppColors.greyDarkHover,
              ),
            ),
            const Spacer(),
            Text(
              '$percent%',
              style: context.textStyle.s12.bold.copyWith(color: color),
            ),
          ],
        ),
        6.szH,
        ClipRRect(
          borderRadius: BorderRadius.circular(AppCircular.r8),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6.h,
            backgroundColor: AppColors.grey1,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
