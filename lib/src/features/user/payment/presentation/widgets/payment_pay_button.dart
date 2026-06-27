part of '../imports/view_imports.dart';

class PaymentPayButton extends StatelessWidget {
  const PaymentPayButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LoadingButton.withWidget(
      height: 54.h,
      borderRadius: AppCircular.r16,
      onTap: () async => onTap(),
      titleAsWidget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lock_rounded,
            size: 20.r,
            color: AppColors.white,
          ),
          9.szW,
          Text(
            LocaleKeys.paymentPayNowBtn,
            style: context.textStyle.s16.bold.setWhiteColor,
          ),
        ],
      ),
    );
  }
}
