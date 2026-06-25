part of '../imports/view_imports.dart';

class _AuthTermsCheckbox extends StatelessWidget {
  const _AuthTermsCheckbox({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
            Container(
            width: 16.r,
            height: 16.r,
            decoration: BoxDecoration(
              color: value ? AppColors.primary : Colors.transparent,
              border: Border.all(
                color: value ? AppColors.primary : const Color(0xFF97999B),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(3.r),
            ),
            child: value
                ? Icon(Icons.check, size: 12.r, color: AppColors.white)
                : null,
          ),
          8.szW,
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Go.to(const TermsAndConditionsScreen());
            },
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: LocaleKeys.authAgreeTo,
                    style: context.textStyle.s12.regular.copyWith(
                      color: const Color(0xFF4B4C4E),
                    ),
                  ),
                  TextSpan(
                    text: LocaleKeys.authTerms,
                    style: context.textStyle.s12.regular.copyWith(
                      color: const Color(0xFF4B4C4E),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        
        ],
      ),
    );
  }
}
