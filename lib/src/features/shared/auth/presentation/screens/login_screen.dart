part of '../imports/view_imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  int _method = 0; // 0 = phone, 1 = email

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // UI-only: navigate straight into the app.
  Future<void> _onLogin() async => Go.offAll(const HomeScreen());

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
                        title: LocaleKeys.authLoginTitle,
                        subtitle: LocaleKeys.authLoginSubtitle,
                      ),
                      28.szH,
                      _AuthSegmented(
                        labels: [
                          LocaleKeys.authViaPhone,
                          LocaleKeys.authViaEmail,
                        ],
                        selected: _method,
                        onChanged: (i) => setState(() => _method = i),
                      ),
                      20.szH,
                      if (_method == 0)
                        AuthPhoneField(controller: _phoneController)
                      else
                        _AuthInputField(
                          label: LocaleKeys.authEmailLabel,
                          hint: LocaleKeys.authEmailHint,
                          controller: _emailController,
                          inputType: TextInputType.emailAddress,
                        ),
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
                            style: context.textStyle.s12.medium.setPrimaryColor,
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
      ),
    );
  }
}
