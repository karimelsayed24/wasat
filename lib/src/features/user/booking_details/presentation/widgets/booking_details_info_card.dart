part of '../imports/view_imports.dart';

class _BookingDetailsInfoCard extends StatelessWidget {
  const _BookingDetailsInfoCard({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary700.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppCircular.r20),
                ),
                child: Text(
                  booking.providerName,
                  style: context.textStyle.s14.medium.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ),
              const Spacer(),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${booking.price}',
                    style: context.textStyle.s20.bold.copyWith(
                      color: AppColors.primary700,
                    ),
                  ),
                  2.szW,
                  AppAssets.svg.appSvg.ryal.svg(
                    width: 14.w,
                    height: 16.h,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary700,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ],
          ),
          14.szH,

          _InfoRow(
            icon: AppAssets.svg.appSvg.timePass.svg(),

            text: booking.duration,
            textColor: AppColors.primary700,
          ),
          8.szH,
          _InfoRow(
            icon: AppAssets.svg.appSvg.file.svg(),
            text:
                '${LocaleKeys.bookingDetailsOrderNumberLabel.tr()} : ${booking.orderNumber}',
          ),
          8.szH,
          _InfoRow(
            icon: AppAssets.svg.appSvg.calendar.svg(),
            text:
                '${LocaleKeys.myBookingsBookingDateLabel.tr()} : ${booking.date}',
          ),
          8.szH,
          _InfoRow(icon: AppAssets.svg.appSvg.clock.svg(), text: booking.time),
          8.szH,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppAssets.svg.appSvg.pinLocation.svg(),
              8.szW,
              Text(
                '${LocaleKeys.bookingDetailsLocationLabel.tr()} : ',
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.greyDarkHover,
                ),
              ),
              Text(
                booking.location,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.primary400,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primary400,
                ),
              ),
             
            ],
          ),
          16.szH,
          Divider(
            height: 1.h,
            thickness: 1,
            color: AppColors.border,
          ),
          14.szH,
          if (booking.status == BookingStatus.cancelled &&
              booking.cancellationReason != null) ...[
            Text(
              LocaleKeys.bookingStatusCancelledReasonTitle,
              style: context.textStyle.s14.regular.copyWith(
                color: AppColors.primary700,
              ),
            ),
            8.szH,
            Text(
              booking.cancellationReason!,
              textAlign: TextAlign.right,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.hintText,
                height: 1.6,
              ),
            ),
            14.szH,
          ],
          Text(
            LocaleKeys.bookingDetailsNotesTitle,
            style: context.textStyle.s14.regular.copyWith(
              color: AppColors.primary700,
            ),
          ),
          8.szH,
          Text(
            booking.notes,
            textAlign: TextAlign.right,
            style: context.textStyle.s12.regular.copyWith(
              color: AppColors.hintText,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, this.textColor});

  final Widget icon;
  final String text;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
         icon,
          8.szW,
        Text(
          text,
          style: context.textStyle.s12.regular.copyWith(
            color: textColor ?? AppColors.greyDarkHover,
          ),
        ),
       
      ],
    );
  }
}
