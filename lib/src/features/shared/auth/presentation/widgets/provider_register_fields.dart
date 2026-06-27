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
          icon: Icons.collections_rounded,
          title: LocaleKeys.authPortfolioSection,
        ),
        8.szH,
        Text(
          LocaleKeys.authPortfolioHint,
          style: context.textStyle.s12.regular.setHintColor,
        ),
        12.szH,
        const _ProviderPortfolioUpload(),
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

/// Multi-image portfolio picker for provider registration (UI-only).
class _ProviderPortfolioUpload extends StatefulWidget {
  const _ProviderPortfolioUpload();

  @override
  State<_ProviderPortfolioUpload> createState() =>
      _ProviderPortfolioUploadState();
}

class _ProviderPortfolioUploadState extends State<_ProviderPortfolioUpload> {
  final List<File> _images = [];

  Future<void> _pick() async {
    final picked = await ImageHelper.getImages();
    if (picked.isEmpty) return;
    setState(() => _images.addAll(picked));
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      children: [
        for (var i = 0; i < _images.length; i++)
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppCircular.r12),
                child: Image.file(
                  _images[i],
                  width: 84.r,
                  height: 84.r,
                  fit: BoxFit.cover,
                ),
              ),
              PositionedDirectional(
                top: 4.r,
                end: 4.r,
                child: GestureDetector(
                  onTap: () => setState(() => _images.removeAt(i)),
                  child: Container(
                    padding: EdgeInsets.all(2.r),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      size: 14.r,
                      color: AppColors.error,
                    ),
                  ),
                ),
              ),
            ],
          ),
        GestureDetector(
          onTap: _pick,
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 84.r,
            height: 84.r,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r12),
              border: Border.all(color: AppColors.primary100),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_a_photo_rounded,
                  size: 22.r,
                  color: AppColors.primary,
                ),
                4.szH,
                Text(
                  LocaleKeys.authPortfolioAdd,
                  style: context.textStyle.s10.medium.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ],
            ),
          ),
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
