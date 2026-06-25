part of '../imports/view_imports.dart';

class _HomeDiscoverButton extends StatelessWidget {
  const _HomeDiscoverButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => HomeParams.instance.updateNavValue(1),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
          gradient: AppColors.gradient,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          boxShadow: [AppColors.containerShadow],
        ),
        padding: EdgeInsets.all(18.w),
        child: Row(
          children: [
            Text(
              LocaleKeys.homeDiscoverPresenters,
              textAlign: TextAlign.center,
              style: context.textStyle.s16.bold.setWhiteColor,
            ),
                    const Spacer(),
            AppAssets.svg.appSvg.searchGroup.svg(),
          ],
        ),
      ),
    );
  }
}
