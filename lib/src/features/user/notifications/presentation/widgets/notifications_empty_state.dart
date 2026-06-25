part of '../imports/view_imports.dart';

class _NotificationsEmptyState extends StatelessWidget {
  const _NotificationsEmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 110.r,
            height: 110.r,
            decoration: const BoxDecoration(
              color: AppColors.primary50,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.notifications_off_outlined,
                size: 56.r,
                color: AppColors.primary400,
              ),
            ),
          ),
          22.szH,
          Text(
            LocaleKeys.notifEmptyState,
            textAlign: TextAlign.center,
            style: context.textStyle.s14.medium.copyWith(
              color: const Color(0xFF575757),
            ),
          ),
        ],
      ),
    );
  }
}
