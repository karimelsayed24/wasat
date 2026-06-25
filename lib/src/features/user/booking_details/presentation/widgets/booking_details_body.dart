part of '../imports/view_imports.dart';

class _BookingDetailsBody extends StatelessWidget {
  const _BookingDetailsBody({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _BookingDetailsHeader(thumbnail: booking.thumbnail),
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.only(top: 226.h, bottom: 110.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _BookingDetailsInfoCard(booking: booking),
                18.szH,
                if (booking.status == BookingStatus.pending ||
                    booking.status == BookingStatus.approvedPendingPayment)
                  _BookingStatusBanner(status: booking.status),
                if (booking.status == BookingStatus.pending) ...[
                  12.szH,
                  if (FlavorConfig.isProvider)
                    const _SendOfferButton()
                  else
                    const _BookingCancelButton(),
                ],
                if (booking.status == BookingStatus.current) ...[
                   _ExtraInvoiceLink(
                    
                       onTap: () => Go.to(InvoiceScreen(booking: booking)),
                  ),
                ],
                if (booking.status.isInvoiced) ...[
                  _BookingInvoiceSummary(invoice: booking.invoice),
                  14.szH,
                  GestureDetector(
                    onTap: () => Go.to(InvoiceScreen(booking: booking)),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      height: 52.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary700,
                        borderRadius: BorderRadius.circular(AppCircular.r16),
                        boxShadow: [AppColors.containerShadow],
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            size: 18.r,
                            color: AppColors.white,
                          ),
                          8.szW,
                          Text(
                            LocaleKeys.bookingDetailsViewInvoice,
                            style: context.textStyle.s14.medium.setWhiteColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (booking.status == BookingStatus.approvedPendingPayment)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(25.w, 12.h, 25.w, 16.h),
                child: _GoToPaymentButton(booking: booking),
              ),
            ),
          ),
        const _BookingDetailsAppBar(),
      ],
    );
  }
}

/// Provider flavor — entry point to compose a milestone-based price offer
/// for a newly received order request.
class _SendOfferButton extends StatelessWidget {
  const _SendOfferButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(const CreateOfferScreen()),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          boxShadow: [AppColors.containerShadow],
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_offer_rounded,
              size: 18.r,
              color: AppColors.white,
            ),
            8.szW,
            Text(
              LocaleKeys.offerCreateTitle,
              style: context.textStyle.s14.bold.setWhiteColor,
            ),
          ],
        ),
      ),
    );
  }
}
