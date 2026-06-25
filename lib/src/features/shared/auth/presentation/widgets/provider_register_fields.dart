part of '../imports/view_imports.dart';

/// Extra registration fields shown only in the provider flavor:
/// a public bio + bank payout details (used by the escrow payout flow).
class _ProviderRegisterFields extends StatelessWidget {
  const _ProviderRegisterFields({
    required this.bioController,
    required this.bankNameController,
    required this.accountNumberController,
    required this.ibanController,
  });

  final TextEditingController bioController;
  final TextEditingController bankNameController;
  final TextEditingController accountNumberController;
  final TextEditingController ibanController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AuthInputField(
          label: LocaleKeys.authBioLabel,
          hint: LocaleKeys.authBioHint,
          controller: bioController,
          inputType: TextInputType.multiline,
          maxLines: 4,
        ),
        24.szH,
        _ProviderSectionTitle(
          icon: Icons.account_balance_rounded,
          title: LocaleKeys.authBankSection,
        ),
        16.szH,
        _AuthInputField(
          label: LocaleKeys.authBankNameLabel,
          controller: bankNameController,
        ),
        16.szH,
        _AuthInputField(
          label: LocaleKeys.authAccountNumberLabel,
          controller: accountNumberController,
          inputType: TextInputType.number,
        ),
        16.szH,
        _AuthInputField(
          label: LocaleKeys.authIbanLabel,
          controller: ibanController,
          inputType: TextInputType.text,
        ),
      ],
    );
  }
}

class _ProviderSectionTitle extends StatelessWidget {
  const _ProviderSectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36.r,
          height: 36.r,
          decoration: BoxDecoration(
            color: AppColors.primary50,
            borderRadius: BorderRadius.circular(AppCircular.r10),
          ),
          child: Center(
            child: Icon(icon, size: 20.r, color: AppColors.primary),
          ),
        ),
        10.szW,
        Text(title, style: context.textStyle.s15.bold.setMainTextColor),
      ],
    );
  }
}
