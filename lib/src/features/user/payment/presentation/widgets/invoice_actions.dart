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
        LoadingButton.withWidget(
          height: 54.h,
          borderRadius: AppCircular.r16,
          onTap: () async => onDownload(),
          titleAsWidget: Row(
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
