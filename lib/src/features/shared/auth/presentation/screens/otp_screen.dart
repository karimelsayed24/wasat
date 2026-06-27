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

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // UI-only: route by the verification mode.
  Future<void> _onConfirm() async {
    switch (widget.mode) {
      case OtpMode.register:
        // Providers wait for admin approval; users go straight in.
        if (FlavorConfig.isProvider) {
          Go.offAll(const ProviderPendingApprovalScreen());
        } else {
          Go.offAll(const HomeScreen());
        }
        break;
      case OtpMode.forgetPassword:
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

  Future<void> _onResend() async {}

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
      ),
    );
  }
}
