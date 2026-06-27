part of '../imports/view_imports.dart';

class _MyBookingCard extends StatelessWidget {
  const _MyBookingCard({required this.booking});

  final BookingEntity booking;

  void _openDetails() {
    // An order awaiting the provider's price offer opens the offer screen
    // (review → accept & pay); everything else opens order tracking.
    if (booking.status == BookingStatus.approvedPendingPayment) {
      Go.to(PriceOfferScreen(booking: booking));
    } else {
      Go.to(BookingDetailsScreen(booking: booking));
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = booking.status;
    return GestureDetector(
      onTap: _openDetails,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(AppPadding.pW16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // header: status chip + order number
            Row(
              children: [
                _BookingStatusChip(status: status),
                const Spacer(),
                Text(
                  booking.orderNumber,
                  style: context.textStyle.s12.bold.copyWith(
                    color: AppColors.neutral400,
                  ),
                ),
              ],
            ),
            12.szH,
            // service title
            Text(
              booking.serviceTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.s15.bold.setMainTextColor,
            ),
            8.szH,
            // provider name
            Row(
              children: [
                Icon(
                  Icons.person_outline_rounded,
                  size: 15.r,
                  color: AppColors.greyDarkActive,
                ),
                6.szW,
                Expanded(
                  child: Text(
                    booking.providerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyle.s12.regular.copyWith(
                      color: AppColors.neutral600,
                    ),
                  ),
                ),
              ],
            ),
            if (status.showsProgress)
              _BookingProgressBlock(booking: booking)
            else
              _BookingPlainFooter(booking: booking),
          ],
        ),
      ),
    );
  }
}

class _BookingStatusChip extends StatelessWidget {
  const _BookingStatusChip({required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: status.softColor,
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Text(
        status.labelKey.tr(),
        style: context.textStyle.s11.medium.copyWith(
          color: status.accentColor,
        ),
      ),
    );
  }
}

/// Progress block shown for current / completed orders: phase counter,
/// percentage, progress bar and a price + date footer row.
class _BookingProgressBlock extends StatelessWidget {
  const _BookingProgressBlock({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    final status = booking.status;
    final percent = booking.progressPercent.clamp(0, 100);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        14.szH,
        Row(
          children: [
            Text(
              '${LocaleKeys.offerMilestone} ${booking.currentPhaseNumber} ${LocaleKeys.orderOf} ${booking.totalPhases}',
              style: context.textStyle.s11.regular.copyWith(
                color: AppColors.neutral600,
              ),
            ),
            const Spacer(),
            Text(
              '${LocaleKeys.myBookingsProgressDone} $percent%',
              style: context.textStyle.s12.bold.copyWith(
                color: status.accentColor,
              ),
            ),
          ],
        ),
        6.szH,
        ClipRRect(
          borderRadius: BorderRadius.circular(AppCircular.r8),
          child: LinearProgressIndicator(
            value: percent / 100,
            minHeight: 8.h,
            backgroundColor: AppColors.grey1,
            valueColor: AlwaysStoppedAnimation<Color>(status.accentColor),
          ),
        ),
        12.szH,
        Row(
          children: [
            Text(
              '${booking.price} ${LocaleKeys.walletCurrency}',
              style: context.textStyle.s16.bold.setMainTextColor,
            ),
            const Spacer(),
            Text(
              booking.date,
              style: context.textStyle.s11.regular.copyWith(
                color: AppColors.neutral400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Footer for new / awaiting-offer / cancelled orders: divider then the
/// price (when an offer exists) at the START and the date at the END.
class _BookingPlainFooter extends StatelessWidget {
  const _BookingPlainFooter({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        12.szH,
        const Divider(height: 1, thickness: 1, color: AppColors.border),
        12.szH,
        Row(
          children: [
            if (booking.price > 0)
              Text(
                '${booking.price} ${LocaleKeys.walletCurrency}',
                style: context.textStyle.s16.bold.setMainTextColor,
              )
            else
              Text(
                '—',
                style: context.textStyle.s14.regular.copyWith(
                  color: AppColors.neutral400,
                ),
              ),
            const Spacer(),
            Text(
              booking.date,
              style: context.textStyle.s11.regular.copyWith(
                color: AppColors.neutral400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
