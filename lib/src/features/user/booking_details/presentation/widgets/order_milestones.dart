part of '../imports/view_imports.dart';

/// Escrow reassurance banner shown on the order details (optional).
class _OrderEscrowNote extends StatelessWidget {
  const _OrderEscrowNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.primary100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36.r,
            height: 36.r,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.verified_user_rounded,
                size: 20.r,
                color: AppColors.primary,
              ),
            ),
          ),
          10.szW,
          Expanded(
            child: Text(
              LocaleKeys.orderEscrowNote,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.primary700,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Held-escrow summary card: the amount currently held safe in Wasat.
class _OrderEscrowSummary extends StatelessWidget {
  const _OrderEscrowSummary({required this.booking});

  final BookingEntity booking;

  /// Amount already paid into escrow (sum of completed milestone prices).
  int get _held => booking.milestones
      .where((m) => m.status.isDone)
      .fold(0, (sum, m) => sum + m.price);

  /// Full order value (sum of all milestones, falling back to booking price).
  int get _total {
    final milestonesTotal =
        booking.milestones.fold(0, (sum, m) => sum + m.price);
    return milestonesTotal > 0 ? milestonesTotal : booking.price;
  }

  @override
  Widget build(BuildContext context) {
    final currency = LocaleKeys.walletCurrency.tr();
    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  textBaseline: TextBaseline.alphabetic,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  children: [
                    Text(
                      '$_held $currency',
                      style: context.textStyle.s20.bold.setMainTextColor,
                    ),
                    6.szW,
                    Text(
                      '${LocaleKeys.orderOf.tr()} $_total $currency',
                      style: context.textStyle.s12.medium.copyWith(
                        color: AppColors.neutral400,
                      ),
                    ),
                  ],
                ),
                6.szH,
                Text(
                  LocaleKeys.orderHeldSafe,
                  style: context.textStyle.s12.regular.copyWith(
                    color: AppColors.neutral600,
                  ),
                ),
              ],
            ),
          ),
          12.szW,
          Container(
            width: 48.r,
            height: 48.r,
            decoration: const BoxDecoration(
              color: AppColors.primary50,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.verified_user_rounded,
                size: 24.r,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The milestone-based execution timeline.
class _OrderMilestones extends StatelessWidget {
  const _OrderMilestones({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.orderExecutionPhases,
          style: context.textStyle.s16.bold.setMainTextColor,
        ),
        14.szH,
        ...List.generate(booking.milestones.length, (i) {
          final m = booking.milestones[i];
          final isLast = i == booking.milestones.length - 1;
          return _MilestoneRow(milestone: m, isLast: isLast);
        }),
      ],
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  const _MilestoneRow({required this.milestone, required this.isLast});

  final OrderMilestone milestone;
  final bool isLast;

  bool get _isNotStarted =>
      milestone.status == MilestoneStatus.upcoming ||
      milestone.status == MilestoneStatus.awaitingPayment;

  @override
  Widget build(BuildContext context) {
    final titleColor = _isNotStarted ? AppColors.neutral400 : AppColors.main;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // timeline column: status dot + connector line
          Column(
            children: [
              _MilestoneDot(milestone: milestone),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.w,
                    margin: EdgeInsets.symmetric(vertical: 4.h),
                    color: AppColors.border,
                  ),
                ),
            ],
          ),
          12.szW,
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(bottom: isLast ? 0 : 18.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${milestone.price} ${LocaleKeys.walletCurrency.tr()}',
                        style: context.textStyle.s13.bold.setMainTextColor,
                      ),
                      10.szW,
                      Expanded(
                        child: Text(
                          milestone.title,
                          style: context.textStyle.s13.bold.copyWith(
                            color: titleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  6.szH,
                  Text(
                    milestone.description,
                    style: context.textStyle.s11.regular.copyWith(
                      color: AppColors.neutral600,
                      height: 1.5,
                    ),
                  ),
                  6.szH,
                  _MilestoneStatusLine(milestone: milestone),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Timeline status dot: filled red (active), success check (done),
/// empty grey-bordered (not started).
class _MilestoneDot extends StatelessWidget {
  const _MilestoneDot({required this.milestone});

  final OrderMilestone milestone;

  @override
  Widget build(BuildContext context) {
    final status = milestone.status;
    final isActive = status == MilestoneStatus.inProgress ||
        status == MilestoneStatus.awaitingConfirm;

    if (status.isDone) {
      return Container(
        width: 24.r,
        height: 24.r,
        decoration: const BoxDecoration(
          color: AppColors.success,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(
            Icons.check_rounded,
            size: 15.r,
            color: AppColors.white,
          ),
        ),
      );
    }

    if (isActive) {
      return Container(
        width: 24.r,
        height: 24.r,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      );
    }

    // not started → empty grey-bordered circle
    return Container(
      width: 24.r,
      height: 24.r,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 2.r),
      ),
    );
  }
}

/// Status line under the milestone description.
class _MilestoneStatusLine extends StatelessWidget {
  const _MilestoneStatusLine({required this.milestone});

  final OrderMilestone milestone;

  @override
  Widget build(BuildContext context) {
    switch (milestone.status) {
      case MilestoneStatus.awaitingConfirm:
        return Text(
          LocaleKeys.milestoneStatusAwaitingConfirm,
          style: context.textStyle.s12.bold.copyWith(color: AppColors.primary),
        );
      case MilestoneStatus.completed:
        return Text(
          LocaleKeys.milestoneStatusCompleted,
          style: context.textStyle.s12.medium.copyWith(color: AppColors.success),
        );
      case MilestoneStatus.upcoming:
      case MilestoneStatus.awaitingPayment:
        return Text(
          LocaleKeys.milestoneNotStarted,
          style: context.textStyle.s12.regular.copyWith(
            color: AppColors.neutral400,
          ),
        );
      case MilestoneStatus.inProgress:
        return Text(
          milestone.status.labelKey.tr(),
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.primary,
          ),
        );
    }
  }
}

/// Sticky bottom bar shown only when a phase awaits the client's confirmation.
class _OrderConfirmBar extends StatelessWidget {
  const _OrderConfirmBar({required this.amount, required this.orderId});

  final int amount;
  final String orderId;

  Future<void> _confirmAndPay() async {
    final paid = await Go.to<bool>(
      EscrowPaymentScreen(
        amount: amount,
        label: LocaleKeys.orderConfirmReceivePay,
      ),
    );
    if (paid == true) OrdersStore.instance.payCurrentMilestone(orderId);
  }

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
          child: GestureDetector(
            onTap: _confirmAndPay,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: 54.h,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppCircular.r16),
              ),
              alignment: Alignment.center,
              child: Text(
                '${LocaleKeys.orderConfirmReceivePay} $amount ${LocaleKeys.walletCurrency}',
                style: context.textStyle.s14.bold.setWhiteColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
