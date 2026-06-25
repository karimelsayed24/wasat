part of '../imports/view_imports.dart';

class _SettingsTabBody extends StatefulWidget {
  const _SettingsTabBody();

  @override
  State<_SettingsTabBody> createState() => _SettingsTabBodyState();
}

class _SettingsTabBodyState extends State<_SettingsTabBody> {
  bool _notificationsEnabled = false;

  Future<void> _startChangePhone() async {
    final phone = UserCubit.instance.user.phoneNumber;
    // Step 1: send verification code to the current (old) number.
    CustomLoading.showFullScreenLoading();
    final sendCubit = ChangePhone1VerifyOldCubit();
    await sendCubit.changePhone1VerifyOld(
      ChangePhone1VerifyOldParams(country_code: '966', phone: phone),
    );
    CustomLoading.hideFullScreenLoading();
    final sent = sendCubit.state.isSuccess;
    await sendCubit.close();
    if (!sent) return;

    // Step 2: confirm the old number with the entered OTP.
    final verifyCubit = ChangePhone2ConfirmOldOTPCubit();
    await ChangePhoneOtpSheet.show(
      Go.context,
      subtitle: LocaleKeys.changePhoneOtpOldSubtitle,
      onConfirm: (code) async {
        await verifyCubit.changePhone2ConfirmOldOTP(
          ChangePhone2ConfirmOldOTPParams(
            country_code: '966',
            phone: phone,
            code: code,
          ),
        );
        if (!verifyCubit.state.isSuccess) return false;
        await NewPhoneSheet.show(Go.context);
        return true;
      },
    );
    await verifyCubit.close();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
      physics: const BouncingScrollPhysics(),
      children: [
        _SettingsRow(
          icon: Icons.person_outline,
          title: LocaleKeys.settingsEditProfile,
          trailing: const _ArrowTrailing(),
          onTap: () => Go.to(const EditProfileScreen()),
        ),
        _SettingsRow(
          icon: Icons.notifications_outlined,
          title: LocaleKeys.settingsNotifications,
          trailing: _AppToggleSwitch(
            value: _notificationsEnabled,
            onChanged: (v) => setState(() => _notificationsEnabled = v),
          ),
        ),
        _SettingsRow(
          icon: Icons.translate_outlined,
          title: LocaleKeys.settingsLanguages,
          trailing: const LanguageSwitchWidget(),
        ),
        _SettingsRow(
          icon: Icons.phone_outlined,
          title: LocaleKeys.changePhone,
          trailing: const _ArrowTrailing(),
          onTap: _startChangePhone,
        ),
        _SettingsRow(
          icon: Icons.delete_outline,
          title: LocaleKeys.settingsDeleteAccount,
          trailing: const _ArrowTrailing(),
          onTap: () => DeleteAccountSheet.show(Go.context),
        ),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6.h),
        padding: EdgeInsets.all(AppPadding.pW12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Row(
          children: [
            Container(
              width: AppSize.sW40,
              height: AppSize.sH40,
              decoration: BoxDecoration(
                color: AppColors.primary50,
                borderRadius: BorderRadius.circular(AppCircular.r12),
              ),
              child: Center(
                child: Icon(icon, size: 20.r, color: AppColors.primary),
              ),
            ),
            12.szW,
            Text(title, style: context.textStyle.s13.medium.setMainTextColor),
            const Spacer(),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _ArrowTrailing extends StatelessWidget {
  const _ArrowTrailing();

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.arrow_forward_ios_rounded,
      size: 14.r,
      color: AppColors.greyDark,
    );
  }
}

class _AppToggleSwitch extends StatelessWidget {
  const _AppToggleSwitch({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Container(
          width: 44.w,
          height: 24.h,
          padding: EdgeInsets.all(3.r),
          decoration: BoxDecoration(
            color: const Color(0xFFEEEEEE),
            borderRadius: BorderRadius.circular(40.r),
          ),
          child: AnimatedAlign(
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            child: Container(
              width: 18.r,
              height: 18.r,
              decoration: BoxDecoration(
                color: AppColors.main,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
