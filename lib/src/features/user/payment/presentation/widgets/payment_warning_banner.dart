part of '../imports/view_imports.dart';

class PaymentWarningBanner extends StatelessWidget {
  const PaymentWarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(
          color: AppColors.warning.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34.r,
            height: 34.r,
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.shield_outlined,
                size: 19.r,
                color: AppColors.warning,
              ),
            ),
          ),
          10.szW,
          Expanded(
            child: Text(
              LocaleKeys.paymentWarningMessage,
              textAlign: TextAlign.start,
              style: context.textStyle.s12.medium.copyWith(
                color: AppColors.neutral700,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
