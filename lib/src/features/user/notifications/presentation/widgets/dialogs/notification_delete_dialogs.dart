part of '../../imports/view_imports.dart';

Future<bool?> showNotificationDeleteConfirmDialog(
  BuildContext context, {
  required bool deleteAll,
}) {
  return showDialog<bool>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.4),
    builder: (_) => _NotificationConfirmDialog(deleteAll: deleteAll),
  );
}

Future<void> showNotificationDeletedDialog(
  BuildContext context, {
  required bool deleteAll,
}) async {
  await showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.4),
    builder: (_) => _NotificationDeletedDialog(deleteAll: deleteAll),
  );
}

class _NotificationConfirmDialog extends StatelessWidget {
  const _NotificationConfirmDialog({required this.deleteAll});

  final bool deleteAll;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 29.h, 24.w, 29.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _DangerTrashCircle(),
            16.szH,
            Text(
              deleteAll
                  ? LocaleKeys.notifDeleteAllConfirm
                  : LocaleKeys.notifDeleteOneConfirm,
              textAlign: TextAlign.center,
              style: context.textStyle.s14.medium.copyWith(
                color: const Color(0xFF575757),
                height: 1.4,
              ),
            ),
            24.szH,
            Row(
              children: [
                Expanded(
                  child: _DialogButton(
                    label: LocaleKeys.notifDeleteBtn,
                    background: const Color(0xFFC00F0C),
                    textColor: AppColors.white,
                    onTap: () => Go.back(true),
                  ),
                ),
                10.szW,
                Expanded(
                  child: _DialogButton(
                    label: LocaleKeys.cancel,
                    background: AppColors.white,
                    textColor: const Color(0xFF78839C),
                    borderColor: const Color(0xFF78839C),
                    onTap: () => Go.back(false),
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

class _NotificationDeletedDialog extends StatefulWidget {
  const _NotificationDeletedDialog({required this.deleteAll});

  final bool deleteAll;

  @override
  State<_NotificationDeletedDialog> createState() =>
      _NotificationDeletedDialogState();
}

class _NotificationDeletedDialogState
    extends State<_NotificationDeletedDialog> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) Go.back();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 39.h, 24.w, 39.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _DangerTrashCircle(),
            16.szH,
            Text(
              widget.deleteAll
                  ? LocaleKeys.notifDeleteAllSuccess
                  : LocaleKeys.notifDeleteOneSuccess,
              textAlign: TextAlign.center,
              style: context.textStyle.s16.medium.copyWith(
                color: const Color(0xFF464646),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DangerTrashCircle extends StatelessWidget {
  const _DangerTrashCircle();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65.r,
      height: 65.r,
      decoration: const BoxDecoration(
        color: Color(0xFFFEE9E7),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: AppAssets.svg.appSvg.trash.svg(
          width: 32.r,
          height: 32.r,
          colorFilter: const ColorFilter.mode(
            Color(0xFFC00F0C),
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.label,
    required this.background,
    required this.textColor,
    required this.onTap,
    this.borderColor,
  });

  final String label;
  final Color background;
  final Color textColor;
  final Color? borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 48.h,
        decoration: BoxDecoration(
          color: background,
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 0.8)
              : null,
          borderRadius: BorderRadius.circular(7.r),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: context.textStyle.s14.medium.copyWith(color: textColor),
        ),
      ),
    );
  }
}
