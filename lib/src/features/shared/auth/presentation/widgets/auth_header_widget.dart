part of '../imports/view_imports.dart';

class _AuthHeaderWidget extends StatelessWidget {
  const _AuthHeaderWidget({this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppPadding.pW20,
        AppPadding.pH14,
        AppPadding.pW20,
        AppPadding.pH10,
      ),
      child: Row(
        children: [
          if (showBack)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Go.back(),
              child: Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                  boxShadow: [AppColors.containerShadow],
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 15.r,
                  color: AppColors.main,
                ),
              ),
            )
          else
            SizedBox(width: 40.r),
          const Spacer(),
          const LanguageSwitchWidget(),
        ],
      ),
    );
  }
}

