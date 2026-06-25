import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../shared/auth/presentation/imports/view_imports.dart';

/// Shown after a provider verifies their phone — they must wait for the
/// Wasat admin team to review and approve the account before they can log in.
class ProviderPendingApprovalScreen extends StatelessWidget {
  const ProviderPendingApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.pW20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Container(
                width: context.width * 0.5,
                height: context.width * 0.5,
                decoration: const BoxDecoration(
                  color: AppColors.primary50,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: AppAssets.lottie.wait.lottie(
                    width: context.width * 0.4,
                    height: context.width * 0.4,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              36.szH,
              Text(
                LocaleKeys.providerPendingTitle,
                textAlign: TextAlign.center,
                style: context.textStyle.s20.bold.setMainTextColor,
              ),
              14.szH,
              Text(
                LocaleKeys.providerPendingSubtitle,
                textAlign: TextAlign.center,
                style: context.textStyle.s14.regular.setHintColor.copyWith(
                  height: 1.7,
                ),
              ),
              20.szH,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.pW16,
                  vertical: AppPadding.pH12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary50,
                  borderRadius: BorderRadius.circular(AppCircular.r12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.notifications_active_rounded,
                      size: 18.r,
                      color: AppColors.primary,
                    ),
                    8.szW,
                    Flexible(
                      child: Text(
                        LocaleKeys.providerPendingNote,
                        style: context.textStyle.s12.medium.copyWith(
                          color: AppColors.primary700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 3),
              LoadingButton(
                title: LocaleKeys.providerPendingBackToLogin,
                color: AppColors.primary,
                borderRadius: AppCircular.r16,
                onTap: () async => Go.offAll(const LoginScreen()),
              ),
              24.szH,
            ],
          ),
        ),
      ),
    );
  }
}
