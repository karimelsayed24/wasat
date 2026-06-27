part of '../imports/view_imports.dart';

class _MoreTabBody extends StatelessWidget {
  const _MoreTabBody();

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _MoreHeader(),
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsetsDirectional.fromSTEB(18.w, 16.h, 18.w, 90.h),
            children: [
              MoreMenuCardWidget(items: MoreItemEntity.generalItems),
              14.szH,
              MoreMenuCardWidget(items: MoreItemEntity.supportItems),
              14.szH,
              MoreMenuCardWidget(items: MoreItemEntity.dangerItems),
            ],
          ),
        ),
      ],
    );
  }
}

/// Gradient account header (matches the provider-profile header style) —
/// user avatar, greeting + name and a phone pill, with a notification bell.
class _MoreHeader extends StatelessWidget {
  const _MoreHeader();

  @override
  Widget build(BuildContext context) {
    final user = UserCubit.instance.user;
    final topPadding = MediaQuery.viewPaddingOf(context).top;
    return Container(
      padding: EdgeInsetsDirectional.only(
        top: topPadding + 12.h,
        start: 18.w,
        end: 18.w,
        bottom: 24.h,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.gradient,
        borderRadius: BorderRadiusDirectional.only(
          bottomStart: Radius.circular(AppCircular.r40),
          bottomEnd: Radius.circular(AppCircular.r40),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
           
              const Spacer(),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Go.to(const NotificationsScreen()),
                child: Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.notifications_rounded,
                      size: 20.r,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          14.szH,
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Go.to(const ProfileInfoScreen()),
            child: Column(
              children: [
                Container(
                  width: 96.r,
                  height: 96.r,
                  padding: EdgeInsets.all(3.r),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2.5),
                  ),
                  child: ClipOval(
                    child: CachedImage(
                      url: user.image,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.zero,
                      bgColor: AppColors.white.withValues(alpha: 0.2),
                    ),
                  ),
                ),
                12.szH,
                Text(
                  LocaleKeys.goodToSee,
                  style: context.textStyle.s11.regular.copyWith(
                    color: AppColors.white.withValues(alpha: 0.85),
                  ),
                ),
                4.szH,
                Text(
                  user.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyle.s18.bold.setWhiteColor,
                ),
                12.szH,
                if (user.phoneNumber.isNotEmpty)
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(AppCircular.r20),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.phone_rounded,
                          size: 14.r,
                          color: AppColors.white,
                        ),
                        6.szW,
                        Text(
                          user.phoneNumber,
                          style: context.textStyle.s12.medium.setWhiteColor,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
