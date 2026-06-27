part of '../imports/view_imports.dart';

/// Prominent escrow reassurance banner — funds are held safely by Wasat
/// until the client confirms each phase is completed.
class PaymentWarningBanner extends StatelessWidget {
  const PaymentWarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.pW14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            AppColors.primary50,
            AppColors.primary50.withValues(alpha: 0.45),
          ],
        ),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.primary100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [AppColors.containerShadow],
            ),
            child: Center(
              child: Icon(
                Icons.verified_user_rounded,
                size: 22.r,
                color: AppColors.primary600,
              ),
            ),
          ),
          12.szW,
          Expanded(
            child: Text(
              LocaleKeys.orderEscrowNote,
              textAlign: TextAlign.start,
              style: context.textStyle.s12.medium.copyWith(
                color: AppColors.neutral700,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
