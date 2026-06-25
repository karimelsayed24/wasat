part of '../imports/view_imports.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _phoneController = TextEditingController();
  final _cubit = ForgetPasswordSendCodeCubit();

  @override
  void dispose() {
    _phoneController.dispose();
    _cubit.close();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    final phone = _phoneController.text.trim();
    await _cubit.forgetPasswordSendCode(
      ForgetPasswordSendCodeParams(
        country_code: kAuthCountryCode,
        phone: phone,
      ),
    );
    if (!mounted || !_cubit.state.isSuccess) return;
    Go.to(
      OtpScreen(
        mode: OtpMode.forgetPassword,
        countryCode: kAuthCountryCode,
        phone: phone,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const _AuthHeaderWidget(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    20.szH,
                    _AuthIntroWidget(
                      title: LocaleKeys.authForgetPasswordTitle,
                      subtitle: LocaleKeys.authForgetPasswordSubtitle,
                    ),
                    33.szH,
                    AuthPhoneField(controller: _phoneController),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(22.w, 0, 22.w, 24.h),
              child: _AuthBottomActions(
                buttonTitle: LocaleKeys.authConfirmButton,
                onTap: _onSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
