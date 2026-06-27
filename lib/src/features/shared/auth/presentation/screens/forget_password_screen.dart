part of '../imports/view_imports.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  // UI-only: go to OTP verification.
  Future<void> _onSubmit() async {
    Go.to(
      OtpScreen(
        mode: OtpMode.forgetPassword,
        countryCode: kAuthCountryCode,
        phone: _phoneController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: AuthBackground(
        child: SafeArea(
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
      ),
    );
  }
}
