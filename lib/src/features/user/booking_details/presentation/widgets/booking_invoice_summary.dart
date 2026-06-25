part of '../imports/view_imports.dart';

class _BookingInvoiceSummary extends StatelessWidget {
  const _BookingInvoiceSummary({required this.invoice});

  final BookingInvoice invoice;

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
              Icon(
                Icons.receipt_long_rounded,
                size: 18.r,
                color: AppColors.primary700,
              ),
              8.szW,
              Text(
                LocaleKeys.bookingInvoiceSummaryTitle,
                style: context.textStyle.s14.medium.copyWith(
                  color: AppColors.neutral800,
                ),
              ),
            ],
          ),
          14.szH,
          _InvoiceRow(
            label: LocaleKeys.bookingDetailsOrderNumberLabel,
            value: invoice.orderNumber,
            showCurrency: false,
          ),
          8.szH,
          _InvoiceRow(
            label: LocaleKeys.bookingInvoiceOrderPrice,
            value: '${invoice.price}',
          ),
          8.szH,
          _InvoiceRow(
            label: LocaleKeys.bookingInvoiceVat,
            value: '${invoice.vat}',
          ),
          12.szH,
          Divider(
            height: 1.h,
            thickness: 1,
            color: AppColors.border,
          ),
          12.szH,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.primary700.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Row(
              children: [
                Text(
                  LocaleKeys.bookingInvoiceTotal,
                  style: context.textStyle.s14.bold.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${invoice.total}',
                      style: context.textStyle.s16.bold.copyWith(
                        color: AppColors.primary700,
                      ),
                    ),
                    4.szW,
                    AppAssets.svg.appSvg.ryal.svg(
                      width: 13.w,
                      height: 15.h,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary700,
                        BlendMode.srcIn,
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

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({
    required this.label,
    required this.value,
    this.showCurrency = true,
  });

  final String label;
  final String value;
  final bool showCurrency;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: context.textStyle.s14.regular.copyWith(
            color: AppColors.neutral600,
          ),
        ),
        const Spacer(),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: context.textStyle.s14.medium.copyWith(
                color: AppColors.neutral800,
              ),
            ),
            if (showCurrency) ...[
              4.szW,
              AppAssets.svg.appSvg.ryal.svg(
                width: 12.w,
                height: 13.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.neutral800,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
