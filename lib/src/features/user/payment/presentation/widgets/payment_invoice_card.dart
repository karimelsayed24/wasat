part of '../imports/view_imports.dart';

class PaymentInvoiceCard extends StatelessWidget {
  const PaymentInvoiceCard({
    super.key,
    required this.invoice,
    this.withVisitPrice = false,
  });

  final BookingInvoice invoice;
  final bool withVisitPrice;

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
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            LocaleKeys.bookingInvoiceSummaryTitle,
            style: context.textStyle.s14.bold.copyWith(
              color: AppColors.secondary800,
            ),
          ),
          14.szH,
          _InvoiceLine(
            label: LocaleKeys.bookingDetailsOrderNumberLabel,
            value: invoice.orderNumber,
            showCurrency: false,
          ),
          8.szH,
          _InvoiceLine(
            label: withVisitPrice
                ? LocaleKeys.bookingInvoiceProviderPrice
                : LocaleKeys.bookingInvoiceOrderPrice,
            value: '${invoice.price}',
          ),
          if (withVisitPrice && invoice.visitPrice != null) ...[
            8.szH,
            _InvoiceLine(
              label: LocaleKeys.bookingInvoiceVisitPrice,
              value: '${invoice.visitPrice}',
            ),
          ],
          8.szH,
          _InvoiceLine(
            label: LocaleKeys.bookingInvoiceVat,
            value: '${invoice.vat}',
          ),
          14.szH,
          Divider(
            height: 1.h,
            thickness: 1,
            color: AppColors.border,
          ),
          14.szH,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Row(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppAssets.svg.appSvg.ryal.svg(
                      width: 14.w,
                      height: 16.h,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary700,
                        BlendMode.srcIn,
                      ),
                    ),
                    4.szW,
                    Text(
                      '${invoice.total}',
                      style: context.textStyle.s18.bold.copyWith(
                        color: AppColors.primary700,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  LocaleKeys.bookingInvoiceTotal,
                  style: context.textStyle.s14.bold.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InvoiceLine extends StatelessWidget {
  const _InvoiceLine({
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
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showCurrency) ...[
              AppAssets.svg.appSvg.ryal.svg(
                width: 12.w,
                height: 13.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.neutral700,
                  BlendMode.srcIn,
                ),
              ),
              4.szW,
            ],
            Text(
              value,
              style: context.textStyle.s14.medium.copyWith(
                color: AppColors.neutral700,
              ),
            ),
          ],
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
