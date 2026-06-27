part of '../imports/view_imports.dart';

class _PresenterTopActions extends StatelessWidget {
  const _PresenterTopActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.presentersTitle,
          style: context.textStyle.s18.bold.setMainTextColor,
        ),
        14.szH,
        Row(
          children: [
            const Expanded(child: _PresenterSearchField()),
            10.szW,
            _SquareAction(
              icon: Icons.tune_rounded,
              filled: true,
              onTap: () => FilterBottomSheet.show(context),
            ),
          ],
        ),
      ],
    );
  }
}

class _PresenterSearchField extends StatelessWidget {
  const _PresenterSearchField();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r20),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20.r, color: AppColors.neutral400),
          10.szW,
          Expanded(
            child: TextField(
              style: context.textStyle.s13.regular.setMainTextColor,
              cursorColor: AppColors.primary,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: LocaleKeys.homeSearchHint,
                hintStyle: context.textStyle.s13.regular.copyWith(
                  color: AppColors.neutral400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SquareAction extends StatelessWidget {
  const _SquareAction({
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 48.r,
        height: 48.r,
        decoration: BoxDecoration(
          color: filled ? AppColors.primary50 : AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r12),
          border: Border.all(
            color: filled ? AppColors.primary50 : AppColors.border,
          ),
          boxShadow: filled ? null : [AppColors.containerShadow],
        ),
        child: Center(
          child: Icon(icon, size: 22.r, color: AppColors.primary),
        ),
      ),
    );
  }
}
