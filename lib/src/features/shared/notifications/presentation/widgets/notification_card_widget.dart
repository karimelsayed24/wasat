part of '../imports/view_imports.dart';

class _NotificationCardWidget extends StatelessWidget {
  final NotificationEntity notificationEntity;
  const _NotificationCardWidget(this.notificationEntity);

  @override
  Widget build(BuildContext context) {
    final bool isUnread = notificationEntity.read == 0;
    return Container(
      padding: EdgeInsets.all(AppPadding.pW12),
      margin: EdgeInsets.symmetric(vertical: AppMargin.mH4),
      decoration: BoxDecoration(
        color: isUnread ? AppColors.primary50 : AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppMargin.mW10,
        children: [
          Container(
            width: AppSize.sW40,
            height: AppSize.sH40,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Center(
              child: AppAssets.svg.baseSvg.notifications.svg(
                width: AppSize.sW20,
                height: AppSize.sH20,
              ),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppMargin.mH6,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notificationEntity.body,
                        style: const TextStyle().setMainTextColor.s11.medium,
                      ),
                    ),
                    if (isUnread) ...[
                      AppMargin.mW6.szW,
                      Container(
                        width: AppSize.sW8,
                        height: AppSize.sH8,
                        margin: EdgeInsets.only(top: AppMargin.mH4),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  notificationEntity.createdAt,
                  style: const TextStyle()
                      .setColor(AppColors.neutral400)
                      .s10
                      .regular,
                ),
              ],
            ),
          ),
          BlocProvider(
            create: (context) =>
                DeleteNotificationCubit(context.read<NotificationsCubit>()),
            child: Builder(
              builder: (context) {
                return Skeleton.ignore(
                  child: AppAssets.svg.baseSvg.deleteAll
                      .svg(width: AppSize.sW25, height: AppSize.sH25)
                      .onClick(
                        onTap: () {
                          final cubit = context.read<DeleteNotificationCubit>();
                          deleteNotifications(
                            cubit: cubit,
                            title: LocaleKeys.deleteNotification,
                            onTap: () async => await cubit
                                .deleteOneNotification(notificationEntity),
                          );
                        },
                      ),
                );
              },
            ),
          ),
        ],
      ),
    ).onClick(
      onTap: () => NotificationRoutes.navigateByType(notificationEntity.toMap),
    );
  }
}
