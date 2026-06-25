part of '../imports/view_imports.dart';

class _BookingStatusBanner extends StatelessWidget {
  const _BookingStatusBanner({required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final text = _bannerText;
    if (text == null) return const SizedBox.shrink();
    final accent = _accentColor;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppCircular.r16),
      ),
      child: Row(
        children: [
          Container(
            width: 30.r,
            height: 30.r,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(_accentIcon, size: 18.r, color: accent),
            ),
          ),
          10.szW,
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.right,
              style: context.textStyle.s12.medium.copyWith(
                color: accent,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color get _accentColor {
    switch (status) {
      case BookingStatus.pending:
        return AppColors.warning;
      case BookingStatus.approvedPendingPayment:
        return AppColors.primary700;
      case BookingStatus.current:
      case BookingStatus.completed:
      case BookingStatus.cancelled:
        return AppColors.primary700;
    }
  }

  IconData get _accentIcon {
    switch (status) {
      case BookingStatus.pending:
        return Icons.hourglass_top_rounded;
      case BookingStatus.approvedPendingPayment:
        return Icons.verified_rounded;
      case BookingStatus.current:
      case BookingStatus.completed:
      case BookingStatus.cancelled:
        return Icons.info_outline_rounded;
    }
  }

  String? get _bannerText {
    switch (status) {
      case BookingStatus.pending:
        return LocaleKeys.bookingStatusPendingBanner;
      case BookingStatus.approvedPendingPayment:
        return LocaleKeys.bookingStatusApprovedBanner;
      case BookingStatus.current:
      case BookingStatus.completed:
      case BookingStatus.cancelled:
        return null;
    }
  }
}

class _GoToPaymentButton extends StatelessWidget {
  const _GoToPaymentButton({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(PaymentScreen(booking: booking)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
          color: AppColors.primary700,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppAssets.svg.appSvg.creditCard.svg(),
            8.szW,
            Text(
              LocaleKeys.bookingActionGoToPayment,
              style: context.textStyle.s14.medium.setWhiteColor,
            ),
          ],
        ),
      ),
    );
  }
}

class _ExtraInvoiceLink extends StatelessWidget {
  const _ExtraInvoiceLink(
     {required this.onTap}
  );
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: 
        onTap,
     
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 13.h),
        decoration: BoxDecoration(
          color: AppColors.primary700.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppCircular.r16),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_rounded,
              size: 18.r,
              color: AppColors.primary700,
            ),
            8.szW,
            Text(
              LocaleKeys.bookingStatusExtraInvoiceBanner,
              style: context.textStyle.s14.medium.copyWith(
                color: AppColors.primary700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
