import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';

/// Full escrow payment screen. Returns `true` (via Go.back) when paid.
class EscrowPaymentScreen extends StatelessWidget {
  const EscrowPaymentScreen({
    super.key,
    required this.amount,
    required this.label,
  });

  /// Amount to pay now (deposit or a phase).
  final int amount;

  /// What this payment is for (e.g. deposit / phase title).
  final String label;

  @override
  Widget build(BuildContext context) {
    final currency = LocaleKeys.walletCurrency;
    return DefaultScaffold(
      title: LocaleKeys.paymentScreenTitle,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  16.szH,
                  // amount card
                  Container(
                    padding: EdgeInsets.all(AppPadding.pW16),
                    decoration: BoxDecoration(
                      gradient: AppColors.gradient,
                      borderRadius: BorderRadius.circular(AppCircular.r20),
                      boxShadow: [AppColors.containerShadow],
                    ),
                    child: Column(
                      children: [
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          style: context.textStyle.s13.medium.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                          ),
                        ),
                        8.szH,
                        Text(
                          '$amount $currency',
                          style: context.textStyle.s32.bold.setWhiteColor,
                        ),
                      ],
                    ),
                  ),
                  16.szH,
                  // escrow reassurance
                  Container(
                    padding: EdgeInsets.all(AppPadding.pW12),
                    decoration: BoxDecoration(
                      color: AppColors.primary50,
                      borderRadius: BorderRadius.circular(AppCircular.r16),
                      border: Border.all(color: AppColors.primary100),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 36.r,
                          height: 36.r,
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.verified_user_rounded,
                              size: 20.r,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        10.szW,
                        Expanded(
                          child: Text(
                            LocaleKeys.orderEscrowNote,
                            style: context.textStyle.s12.regular.copyWith(
                              color: AppColors.primary700,
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  20.szH,
                  Text(
                    LocaleKeys.paymentMethodTitle,
                    style: context.textStyle.s14.bold.setMainTextColor,
                  ),
                  12.szH,
                  // selected payment method
                  Container(
                    padding: EdgeInsets.all(AppPadding.pW12),
                    decoration: BoxDecoration(
                      color: AppColors.primary50,
                      borderRadius: BorderRadius.circular(AppCircular.r16),
                      border: Border.all(color: AppColors.primary, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40.r,
                          height: 40.r,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(AppCircular.r10),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.credit_card_rounded,
                              size: 20.r,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        12.szW,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.paymentMethodElectronic,
                                style: context.textStyle.s13.bold
                                    .setMainTextColor,
                              ),
                              2.szH,
                              Text(
                                LocaleKeys.paymentMethodSecureSubtitle,
                                style: context.textStyle.s11.regular.copyWith(
                                  color: AppColors.neutral600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.check_circle_rounded,
                          size: 22.r,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              AppPadding.pW16,
              AppPadding.pH12,
              AppPadding.pW16,
              AppPadding.pH16,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [AppColors.containerShadow],
            ),
            child: SafeArea(
              top: false,
              child: LoadingButton(
                title: '${LocaleKeys.paymentPayNowBtn} • $amount $currency',
                color: AppColors.primary,
                borderRadius: AppCircular.r16,
                onTap: () async => Go.back(true),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
