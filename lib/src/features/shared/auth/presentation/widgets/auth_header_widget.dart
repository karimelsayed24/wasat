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
                width: 32.r,
                height: 32.r,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 14.r,
                  color: AppColors.main,
                ),
              ),
            )
          else
            SizedBox(width: 32.r),
          Expanded(
            child: Center(
              child: AppAssets.svg.appSvg.appLogo.image(
                height: 60.r,
                fit: BoxFit.contain,
              ),
            ),
          ),
             const LanguageSwitchWidget(),
         
        ],
      ),
    );
  }
}

