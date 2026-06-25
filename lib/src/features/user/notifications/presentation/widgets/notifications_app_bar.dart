part of '../imports/view_imports.dart';

class _NotificationsAppBar extends StatelessWidget {
  const _NotificationsAppBar({this.onDeleteAll});

  final VoidCallback? onDeleteAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 7.h, 24.w, 0),
      child: SizedBox(
        height: 26.r,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Go.back(),
                child: SizedBox(
                  width: 26.r,
                  height: 26.r,
                  child: Icon(
                    context.isRight
                        ? Icons.arrow_forward_ios_rounded
                        : Icons.arrow_back_ios_rounded,
                    size: 18.r,
                    color: const Color(0xFF141414),
                  ),
                ),
              ),
            ),
            Text(
              LocaleKeys.notifGeneralTitle,
              style: context.textStyle.s16.regular.copyWith(
                color: const Color(0xFF141414),
              ),
            ),
            if (onDeleteAll != null)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onDeleteAll,
                  child: Text(
                    LocaleKeys.notificationsDeleteAll,
                    style: context.textStyle.s12.medium.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
