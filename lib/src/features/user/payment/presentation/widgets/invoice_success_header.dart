part of '../imports/view_imports.dart';

class InvoiceSuccessHeader extends StatelessWidget {
  const InvoiceSuccessHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 80.r,
          height: 80.r,
          decoration: BoxDecoration(
            color: AppColors.success.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 56.r,
              height: 56.r,
              decoration: const BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.check_rounded,
                  size: 32.r,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ),
        16.szH,
        Text(
          LocaleKeys.paymentSuccessTitle,
          textAlign: TextAlign.center,
          style: context.textStyle.s18.bold.copyWith(
            color: AppColors.secondary800,
          ),
        ),
      ],
    );
  }
}
