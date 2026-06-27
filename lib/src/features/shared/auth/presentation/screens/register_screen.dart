part of '../imports/view_imports.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _bioController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ibanController = TextEditingController();
  bool _agreedToTerms = false;
  File? _avatar;

  bool get _isProvider => FlavorConfig.isProvider;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _bioController.dispose();
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _ibanController.dispose();
    super.dispose();
  }

  // UI-only: go to OTP verification.
  Future<void> _onRegister() async {
    Go.to(
      OtpScreen(
        mode: OtpMode.register,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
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
                        title: LocaleKeys.authCreateAccount,
                        subtitle: _isProvider
                            ? LocaleKeys.providerRegisterSubtitle
                            : LocaleKeys.authRegisterSubtitle,
                      ),
                      24.szH,
                      _AuthAvatarPicker(
                        file: _avatar,
                        onPick: (file) => setState(() => _avatar = file),
                      ),
                      24.szH,
                      _AuthInputField(
                        label: LocaleKeys.authNameLabel,
                        controller: _nameController,
                        hint: '###########',
                      ),
                      16.szH,
                      AuthPhoneField(controller: _phoneController),
                      16.szH,
                      _AuthInputField(
                        label: LocaleKeys.authEmailLabel,
                        hint: LocaleKeys.authEmailHint,
                        controller: _emailController,
                        inputType: TextInputType.emailAddress,
                      ),
                      16.szH,
                      _AuthPasswordField(
                        label: LocaleKeys.authPasswordLabel,
                        controller: _passwordController,
                      ),
                    16.szH,
                    _AuthPasswordField(
                      label: LocaleKeys.authConfirmPasswordLabel,
                      controller: _confirmPasswordController,
                    ),
                    if (_isProvider) ...[
                      24.szH,
                      _ProviderRegisterFields(
                        bioController: _bioController,
                        bankNameController: _bankNameController,
                        accountNumberController: _accountNumberController,
                        ibanController: _ibanController,
                      ),
                    ],
                    20.szH,
                    
                     _AuthTermsCheckbox(
                        value: _agreedToTerms,
                        onChanged: (v) => setState(() => _agreedToTerms = v),
                      ),
                    
                    20.szH,
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(22.w, 0, 22.w, 24.h),
              child: _AuthBottomActions(
                buttonTitle: LocaleKeys.authCreateAccount,
                onTap: _onRegister,
                secondaryPrefix: LocaleKeys.authHaveAccountQ,
                secondaryAction: LocaleKeys.authLoginButton,
                onSecondaryTap: () => Go.back(),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
