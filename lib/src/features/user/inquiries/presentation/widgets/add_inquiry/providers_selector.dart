part of '../../imports/add_inquiry_imports.dart';

class _ProvidersSelector extends StatelessWidget {
  const _ProvidersSelector({required this.value, required this.onChanged});

  final ProviderScope value;
  final ValueChanged<ProviderScope> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.addInquiryProvidersLabel,
          textAlign: TextAlign.right,
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.greyDarkActive,
          ),
        ),
        12.szH,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProviderOptionTile(
                label: LocaleKeys.addInquiryProvidersNearest,
                selected: value == ProviderScope.nearest,
                onTap: () => onChanged(ProviderScope.nearest),
              ),
              9.szH,
              _ProviderOptionTile(
                label: LocaleKeys.addInquiryProvidersAll,
                selected: value == ProviderScope.all,
                onTap: () => onChanged(ProviderScope.all),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProviderOptionTile extends StatelessWidget {
  const _ProviderOptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22.r,
            height: 22.r,
            decoration: BoxDecoration(
              color: selected ? AppColors.primary700 : AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? AppColors.primary700 : AppColors.greyNormal,
                width: 1.2,
              ),
            ),
            child: selected
                ? Center(
                    child: Icon(
                      Icons.check_rounded,
                      size: 14.r,
                      color: AppColors.white,
                    ),
                  )
                : null,
          ),
          7.szW,
          Text(
            label,
            style: context.textStyle.s14.regular.copyWith(
              color: AppColors.neutral700,
            ),
          ),
        ],
      ),
    );
  }
}
