part of '../imports/view_imports.dart';

/// Escrow amount summary: emphasizes the amount due NOW (deposit / phase)
/// and breaks down total / paid / remaining for the whole order.
class PaymentAmountCard extends StatelessWidget {
  const PaymentAmountCard({
    super.key,
    required this.invoice,
    this.isDeposit = true,
  });

  final BookingInvoice invoice;

  /// First payment of the flow is a 10% deposit; later payments are phases.
  final bool isDeposit;

  int get _total => invoice.total;
  int get _payNow => isDeposit ? (invoice.total * 0.10).round() : invoice.price;
  int get _remaining => (_total - _payNow).clamp(0, _total);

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Headline: amount to pay now ──
          Text(
            isDeposit
                ? LocaleKeys.orderPayDeposit
                : LocaleKeys.orderPayPhase,
            textAlign: TextAlign.end,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.neutral600,
            ),
          ),
          10.szH,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            decoration: BoxDecoration(
              gradient: AppColors.gradient,
              borderRadius: BorderRadius.circular(AppCircular.r12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  offset: const Offset(0, 6),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Row(
              children: [
                Text(
                  LocaleKeys.orderPaidAmount,
                  style: context.textStyle.s14.medium.setWhiteColor,
                ),
                const Spacer(),
                _Amount(
                  value: _payNow,
                  valueStyle: context.textStyle.s20.bold.setWhiteColor,
                  currencyColor: AppColors.white,
                  currencyWidth: 15.w,
                  currencyHeight: 17.h,
                ),
              ],
            ),
          ),
          16.szH,
          // ── Breakdown ──
          _AmountRow(
            label: LocaleKeys.orderTotalAmount,
            value: _total,
            valueColor: AppColors.neutral700,
            bold: true,
          ),
          12.szH,
          _AmountRow(
            label: LocaleKeys.orderRemainingAmount,
            value: _remaining,
            valueColor: AppColors.neutral600,
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.value,
    required this.valueColor,
    this.bold = false,
  });

  final String label;
  final int value;
  final Color valueColor;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final base = context.textStyle.s14;
    return Row(
      children: [
        _Amount(
          value: value,
          valueStyle: (bold ? base.bold : base.medium).copyWith(
            color: valueColor,
          ),
          currencyColor: valueColor,
          currencyWidth: 12.w,
          currencyHeight: 13.h,
        ),
        const Spacer(),
        Text(
          label,
          style: context.textStyle.s14.regular.copyWith(
            color: AppColors.neutral600,
          ),
        ),
      ],
    );
  }
}

/// Currency value + riyal glyph, kept in physical order (number then glyph).
class _Amount extends StatelessWidget {
  const _Amount({
    required this.value,
    required this.valueStyle,
    required this.currencyColor,
    required this.currencyWidth,
    required this.currencyHeight,
  });

  final int value;
  final TextStyle valueStyle;
  final Color currencyColor;
  final double currencyWidth;
  final double currencyHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$value', style: valueStyle),
        4.szW,
        AppAssets.svg.appSvg.ryal.svg(
          width: currencyWidth,
          height: currencyHeight,
          colorFilter: ColorFilter.mode(currencyColor, BlendMode.srcIn),
        ),
      ],
    );
  }
}
