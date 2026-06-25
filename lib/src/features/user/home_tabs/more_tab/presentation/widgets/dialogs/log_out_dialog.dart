part of '../../imports/view_imports.dart';

Future<void> logOut() {
  return showModalBottomSheet<void>(
    context: Go.context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (_) => BlocProvider(
      create: (context) => injector<LogOutCubit>(),
      child: const _LogOutBody(),
    ),
  );
}

class _LogOutBody extends StatelessWidget {
  const _LogOutBody();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 18.h, 24.w, 24.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 50.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey1,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            18.szH,
            Center(
              child: AppAssets.svg.appSvg.logoutIcon.svg(
                width: 48.r,
                height: 48.r,
                fit: BoxFit.contain,
              ),
            ),
            14.szH,
            Center(
              child: Text(
                LocaleKeys.logout,
                style: context.textStyle.s14.bold.setPrimaryColor,
              ),
            ),
            10.szH,
            Center(
              child: Text(
                LocaleKeys.logoutConfirmQuestion,
                textAlign: TextAlign.center,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            22.szH,
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Go.back(),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      height: 46.h,
                      decoration: BoxDecoration(
                        color: AppColors.neutral50,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.cancel,
                        style: context.textStyle.s13.medium.copyWith(
                          color: AppColors.greyDarkActive,
                        ),
                      ),
                    ),
                  ),
                ),
                12.szW,
                Expanded(
                  child: GestureDetector(
                    onTap: () async => context.read<LogOutCubit>().logout(),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      height: 46.h,
                      decoration: BoxDecoration(
                        color: AppColors.main,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.authConfirmButton,
                        style: context.textStyle.s13.bold.setWhiteColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
