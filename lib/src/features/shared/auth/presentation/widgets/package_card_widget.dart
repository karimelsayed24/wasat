part of '../imports/view_imports.dart';

class _PackageCardWidget extends StatelessWidget {
  const _PackageCardWidget({
    required this.name,
    required this.description,
    required this.duration,
    required this.adsCount,
    required this.priceBeforeTax,
    required this.vat,
    required this.total,
    this.onSubscribe,
  });

  final String name;
  final String description;
  final String duration;
  final int adsCount;
  final double priceBeforeTax;
  final double vat;
  final double total;
  final VoidCallback? onSubscribe;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: const Color(0xFFE5E7EB), width: 0.8),
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: context.textStyle.s16.medium.copyWith(
                color: const Color(0xFF101828),
              ),
            ),
          ),
          4.szH,
          Center(
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: context.textStyle.s14.regular.copyWith(
                color: const Color(0xFF4A5565),
              ),
            ),
          ),
          4.szH,
          Center(
            child: Text(
              duration,
              textAlign: TextAlign.center,
              style: context.textStyle.s14.regular.copyWith(
                color: const Color(0xFF6A7282),
              ),
            ),
          ),
          12.szH,
          Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFFF3F4F6), width: 0.8),
                bottom: BorderSide(color: Color(0xFFF3F4F6), width: 0.8),
              ),
            ),
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Column(
              children: [
                _row(context, '$adsCount', LocaleKeys.authPackageAdsCount),
                8.szH,
                _row(
                  context,
                  '${priceBeforeTax.toStringAsFixed(2)} ر.س',
                  LocaleKeys.authPackagePriceBeforeTax,
                ),
                8.szH,
                _row(
                  context,
                  '${vat.toStringAsFixed(2)} ر.س',
                  LocaleKeys.authPackageVat,
                ),
                8.szH,
                _row(
                  context,
                  '${total.toStringAsFixed(2)} ر.س',
                  LocaleKeys.authPackageTotal,
                  highlight: true,
                ),
              ],
            ),
          ),
          16.szH,
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onSubscribe,
            child: Container(
              height: 38.h,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(6.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 3,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                LocaleKeys.authSubscribeNow,
                style: context.textStyle.s14.bold.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(
    BuildContext context,
    String value,
    String label, {
    bool highlight = false,
  }) {
    return Row(
      children: [
       
       
        Text(
          label,
          style: highlight
              ? context.textStyle.s18.medium.copyWith(
                  color: const Color(0xFF101828),
                )
              : context.textStyle.s14.regular.copyWith(
                  color: const Color(0xFF4A5565),
                ),
        ),
         const Spacer(),
         Text(
          value,
          style: highlight
              ? context.textStyle.s18.bold.copyWith(
                  color: const Color(0xFF0FA37F),
                )
              : context.textStyle.s14.medium.copyWith(
                  color: const Color(0xFF101828),
                ),
        ),
      ],
    );
  }
}
