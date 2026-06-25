part of '../imports/view_imports.dart';

class InvoiceActions extends StatelessWidget {
  const InvoiceActions({
    super.key,
    required this.onDownload,
    required this.onBackHome,
  });

  final VoidCallback onDownload;
  final VoidCallback onBackHome;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onDownload,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: 54.h,
            decoration: BoxDecoration(
              gradient: AppColors.gradient,
              borderRadius: BorderRadius.circular(AppCircular.r16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.30),
                  offset: const Offset(0, 6),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  LocaleKeys.paymentSuccessDownloadInvoice,
                  style: context.textStyle.s16.bold.setWhiteColor,
                ),
                9.szW,
                Icon(
                  Icons.file_download_outlined,
                  size: 20.r,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
        ),
        12.szH,
        GestureDetector(
          onTap: onBackHome,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: 54.h,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.primary300),
              borderRadius: BorderRadius.circular(AppCircular.r16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  LocaleKeys.paymentSuccessBackHome,
                  style: context.textStyle.s16.bold.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
                9.szW,
                Icon(
                  context.isRight
                      ? Icons.arrow_back_rounded
                      : Icons.arrow_forward_rounded,
                  size: 20.r,
                  color: AppColors.primary700,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
