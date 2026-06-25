part of '../imports/view_imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cubit = LoginCubit();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _cubit.close();
    super.dispose();
  }

  Future<void> _onLogin() async {
    await _cubit.login(
      LoginParams(
        country_code: kAuthCountryCode,
        phone: _phoneController.text.trim(),
        password: _passwordController.text,
        device_type: Helpers.getDeviceType(),
        device_id: await Helpers.getFcmToken(),
        mac_address: '',
        preferred_locale: Languages.currentLanguage.languageCode,
      ),
    );
    if (!mounted || !_cubit.state.isSuccess) return;
    final user = _cubit.state.data!.data;
    await UserCubit.instance.setUserLoggedIn(
      user: user.toSessionUser(),
      token: user.token,
    );
    if (!mounted) return;
    Go.offAll(const HomeScreen());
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
                      title: LocaleKeys.authLoginTitle,
                      subtitle: LocaleKeys.authLoginSubtitle,
                    ),
                    33.szH,
                    AuthPhoneField(controller: _phoneController),
                    16.szH,
                    _AuthPasswordField(controller: _passwordController),
                    6.szH,
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => Go.to(const ForgetPasswordScreen()),
                        child: Text(
                          LocaleKeys.authForgetPasswordLink,
                          style: context.textStyle.s12.medium.setHintColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(22.w, 0, 22.w, 24.h),
              child: _AuthBottomActions(
                buttonTitle: LocaleKeys.authLoginButton,
                onTap: _onLogin,
                secondaryPrefix: LocaleKeys.authNoAccountQ,
                secondaryAction: LocaleKeys.authCreateAccount,
                onSecondaryTap: () => Go.to(const RegisterScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
