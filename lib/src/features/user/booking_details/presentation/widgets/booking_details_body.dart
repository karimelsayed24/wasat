part of '../imports/view_imports.dart';

class _BookingDetailsBody extends StatelessWidget {
  const _BookingDetailsBody({required this.booking});

  final BookingEntity booking;

  /// The phase awaiting the client's confirmation (if any).
  OrderMilestone? get _awaitingConfirm {
    for (final m in booking.milestones) {
      if (m.status == MilestoneStatus.awaitingConfirm) return m;
    }
    return null;
  }

  bool get _hasMilestones => booking.milestones.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final bottomBar = _buildBottomBar();

    return Stack(
      children: [
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsetsDirectional.only(
            start: 16.w,
            end: 16.w,
            top: 6.h,
            bottom: bottomBar == null ? 24.h : 110.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _OrderServiceHeader(booking: booking),
              if (_hasMilestones) ...[
                16.szH,
                _OrderEscrowSummary(booking: booking),
                18.szH,
                _OrderMilestones(booking: booking),
                16.szH,
                const _OrderEscrowNote(),
              ],
            ],
          ),
        ),
        if (bottomBar != null)
          PositionedDirectional(start: 0, end: 0, bottom: 0, child: bottomBar),
      ],
    );
  }

  /// Status-aware bottom action bar.
  Widget? _buildBottomBar() {
    final awaitingConfirm = _awaitingConfirm;

    // Client tracking: a phase awaits confirmation → confirm & pay.
    if (awaitingConfirm != null) {
      return _OrderConfirmBar(
        amount: awaitingConfirm.price,
        orderId: booking.id,
      );
    }

    // Provider flavor on a brand-new request → compose a price offer.
    if (booking.status == BookingStatus.pending && FlavorConfig.isProvider) {
      return _OrderBottomBar(child: _SendOfferButton(orderId: booking.id));
    }

    // Client side: new request or awaiting payment → cancel the request.
    if (booking.status == BookingStatus.pending ||
        booking.status == BookingStatus.approvedPendingPayment) {
      return const _OrderBottomBar(child: _BookingCancelButton());
    }

    // Contract stage: both parties review and sign.
    if (booking.status == BookingStatus.reviewingContract) {
      return _OrderBottomBar(
        child: LoadingButton(
          title: 'الاطلاع على العقد',
          onTap: () async => Go.to(ContractReviewScreen(booking: booking)),
        ),
      );
    }

    return null;
  }
}

/// Sticky white container wrapping a bottom action button.
class _OrderBottomBar extends StatelessWidget {
  const _OrderBottomBar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.main.withValues(alpha: 0.08),
            blurRadius: 16.r,
            offset: Offset(0, -4.h),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
          child: child,
        ),
      ),
    );
  }
}

/// Provider flavor — entry point to compose a milestone-based price offer
/// for a newly received order request.
class _SendOfferButton extends StatelessWidget {
  const _SendOfferButton({required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(CreateOfferScreen(orderId: orderId)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 54.h,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          boxShadow: [AppColors.containerShadow],
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_offer_rounded, size: 18.r, color: AppColors.white),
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
