part of '../imports/view_imports.dart';

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.title,
    required this.description,
    required this.date,
    this.onDelete,
  });

  final String title;
  final String description;
  final String date;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSize.sW40,
            height: AppSize.sH40,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Center(
              child: Icon(
                Icons.notifications_rounded,
                size: 20.r,
                color: AppColors.primary,
              ),
            ),
          ),
          10.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.start,
                  style: context.textStyle.s12.medium.setMainTextColor,
                ),
                7.szH,
                Text(
                  description,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyle.s10.regular.copyWith(
                    color: AppColors.neutral600,
                    height: 1.5,
                  ),
                ),
                6.szH,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 13.r,
                      color: AppColors.neutral400,
                    ),
                    5.szW,
                    Text(
                      date,
                      style: context.textStyle.s12.regular.copyWith(
                        color: AppColors.neutral400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          10.szW,
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onDelete,
            child: Container(
              width: 28.r,
              height: 28.r,
              decoration: BoxDecoration(
                color: AppColors.errorBackground,
                borderRadius: BorderRadius.circular(AppCircular.r8),
              ),
              child: Center(
                child: AppAssets.svg.appSvg.trash.svg(
                  width: 14.r,
                  height: 14.r,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
