import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../cubits/change_phone_3_send_new_number_otp_cubit.dart';
import '../../../../../../cubits/change_phone_4_confirm_new_otp_cubit.dart';
import '../../../../../../models/change_phone3_send_new_number_otp_params.dart';
import '../../../../../../models/change_phone4_confirm_new_otp_params.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../../core/widgets/sheets/generic_success_sheet.dart';
import 'change_phone_otp_sheet.dart';

/// Fixed dialing code — the phone field is locked to Saudi Arabia (ar flag).
const String _kChangePhoneCountryCode = '966';

class NewPhoneSheet extends StatefulWidget {
  const NewPhoneSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,

        ),
        child: const NewPhoneSheet(),
      ),
    );
  }

  @override
  State<NewPhoneSheet> createState() => _NewPhoneSheetState();
}

class _NewPhoneSheetState extends State<NewPhoneSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final newPhone = _controller.text.trim();
    // Step 3: send verification code to the new number.
    final sendCubit = ChangePhone3SendNewNumberOTPCubit();
    await sendCubit.changePhone3SendNewNumberOTP(
      ChangePhone3SendNewNumberOTPParams(
        country_code: _kChangePhoneCountryCode,
        phone: newPhone,
      ),
    );
    final sent = sendCubit.state.isSuccess;
    await sendCubit.close();
    if (!mounted || !sent) return;
    Go.back();

    // Step 4: confirm the new number with the entered OTP.
    final verifyCubit = ChangePhone4ConfirmNewOTPCubit();
    await ChangePhoneOtpSheet.show(
      Go.context,
      subtitle: LocaleKeys.changePhoneOtpNewSubtitle,
      onConfirm: (code) async {
        await verifyCubit.changePhone4ConfirmNewOTP(
          ChangePhone4ConfirmNewOTPParams(
            country_code: _kChangePhoneCountryCode,
            phone: newPhone,
            code: code,
          ),
        );
        if (!verifyCubit.state.isSuccess) return false;
        final user = verifyCubit.state.data!.data;
        await UserCubit.instance.updateUser(
          UserCubit.instance.user.copyWith(phoneNumber: user.phone),
        );
        await GenericSuccessSheet.show(
          Go.context,
          title: LocaleKeys.changePhoneSuccess,
        );
        return true;
      },
    );
    await verifyCubit.close();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 24.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 50.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey1,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            18.szH,
            Center(
              child: Text(
                LocaleKeys.changePhoneNewTitle,
                style: context.textStyle.s14.bold.setPrimaryColor,
              ),
            ),
            10.szH,
            Center(
              child: Text(
                LocaleKeys.changePhoneNewSubtitle,
                textAlign: TextAlign.center,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            22.szH,
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                LocaleKeys.changePhoneNewLabel,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            10.szH,
            Container(
              decoration: BoxDecoration(
                color: AppColors.neutral50,
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  Container(
                    width: 27.w,
                    height: 19.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/svg/app_svg/ar_flag.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  10.szW,
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      keyboardType: TextInputType.phone,
                      textAlign: TextAlign.right,
                      style: context.textStyle.s14.regular,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        hintText: '+955 3245609127',
                        hintStyle: context.textStyle.s14.regular.copyWith(
                          color: AppColors.neutral400,
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            22.szH,
            GestureDetector(
              onTap: _confirm,
              behavior: HitTestBehavior.opaque,
              child: Container(
                height: 46.h,
                decoration: BoxDecoration(
                  color: AppColors.main,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.authConfirmButton,
                  style: context.textStyle.s14.bold.setWhiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
