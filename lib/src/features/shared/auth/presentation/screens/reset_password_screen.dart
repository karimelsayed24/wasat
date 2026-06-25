part of '../imports/view_imports.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({
    super.key,
    required this.countryCode,
    required this.phone,
    required this.code,
  });

  final String countryCode;
  final String phone;
  final String code;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _cubit = ForgetPasswordResetCubit();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    _cubit.close();
    super.dispose();
  }

  Future<void> _onConfirm() async {
    await _cubit.forgetPasswordReset(
      ForgetPasswordResetParams(
        country_code: widget.countryCode,
        phone: widget.phone,
        code: widget.code,
        password: _passwordController.text,
      ),
    );
    if (!mounted || !_cubit.state.isSuccess) return;
    await AuthSuccessDialog.show(
      context,
      message: LocaleKeys.authSuccessRequest,
    );
    if (!mounted) return;
    Go.offAll(const LoginScreen());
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
                      title: LocaleKeys.authResetPasswordTitle,
                      subtitle: LocaleKeys.authResetPasswordSubtitle,
                    ),
                    37.szH,
                    _AuthPasswordField(
                      label: LocaleKeys.authNewPasswordLabel,
                      controller: _passwordController,
                    ),
                    16.szH,
                    _AuthPasswordField(
                      label: LocaleKeys.authConfirmNewPasswordLabel,
                      controller: _confirmController,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(22.w, 0, 22.w, 24.h),
              child: _AuthBottomActions(
                buttonTitle: LocaleKeys.authConfirmButton,
                onTap: _onConfirm,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
