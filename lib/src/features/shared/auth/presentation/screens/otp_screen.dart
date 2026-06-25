part of '../imports/view_imports.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.mode,
    required this.countryCode,
    required this.phone,
  });

  final OtpMode mode;
  final String countryCode;
  final String phone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _controller = TextEditingController();
  final _activateCubit = ActivateAccountCubit();
  final _checkCodeCubit = ForgetPasswordCheckCodeCubit();
  final _resendCubit = ResendActivationCodeCubit();
  final _sendCodeCubit = ForgetPasswordSendCodeCubit();

  @override
  void dispose() {
    _controller.dispose();
    _activateCubit.close();
    _checkCodeCubit.close();
    _resendCubit.close();
    _sendCodeCubit.close();
    super.dispose();
  }

  Future<void> _onConfirm() async {
    switch (widget.mode) {
      case OtpMode.register:
        await _activateCubit.activateAccount(
          ActivateAccountParams(
            country_code: widget.countryCode,
            phone: widget.phone,
            code: _controller.text.trim(),
          ),
        );
        if (!mounted || !_activateCubit.state.isSuccess) return;
        // Provider accounts must be approved by the admin before they can
        // log in — park them on the pending-approval screen instead of home.
        if (FlavorConfig.isProvider) {
          Go.offAll(const ProviderPendingApprovalScreen());
          break;
        }
        final user = _activateCubit.state.data!.data;
        await UserCubit.instance.setUserLoggedIn(
          user: user.toSessionUser(),
          token: user.token,
        );
        if (!mounted) return;
        Go.offAll(const HomeScreen());
        break;
      case OtpMode.forgetPassword:
        await _checkCodeCubit.forgetPasswordCheckCode(
          ForgetPasswordCheckCodeParams(
            country_code: widget.countryCode,
            phone: widget.phone,
            code: _controller.text.trim(),
          ),
        );
        if (!mounted || !_checkCodeCubit.state.isSuccess) return;
        Go.to(
          ResetPasswordScreen(
            countryCode: widget.countryCode,
            phone: widget.phone,
            code: _controller.text.trim(),
          ),
        );
        break;
    }
  }

  Future<void> _onResend() async {
    switch (widget.mode) {
      case OtpMode.register:
        await _resendCubit.resendActivationCode(
          ResendActivationCodeParams(
            country_code: widget.countryCode,
            phone: widget.phone,
          ),
        );
        break;
      case OtpMode.forgetPassword:
        await _sendCodeCubit.forgetPasswordSendCode(
          ForgetPasswordSendCodeParams(
            country_code: widget.countryCode,
            phone: widget.phone,
          ),
        );
        break;
    }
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
                      title: LocaleKeys.authOtpTitle,
                      subtitle: LocaleKeys.authOtpSubtitle,
                    ),
                    40.szH,
                    _OtpInputWidget(controller: _controller),
                    31.szH,
                    _OtpTimerWidget(onResend: _onResend),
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
