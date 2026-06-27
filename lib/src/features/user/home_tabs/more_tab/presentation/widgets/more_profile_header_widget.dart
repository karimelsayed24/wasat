part of '../imports/view_imports.dart';

class MoreProfileHeaderWidget extends StatelessWidget {
  const MoreProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    final user = UserCubit.instance.user;
    return Container(
      padding: EdgeInsets.all(AppPadding.pW14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppMargin.mW12,
        children: [
          Stack(
            children: [
              Container(
                padding: EdgeInsets.all(AppPadding.pH2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary,
                    width: AppSize.sW2,
                  ),
                ),
                child: CachedImage(
                  url: user.image,
                  boxShape: BoxShape.circle,
                  width: AppSize.sH55,
                  height: AppSize.sH55,
                ),
              ),
              PositionedDirectional(
                bottom: 0,
                end: 0,
                child: Container(
                  width: AppSize.sW20,
                  height: AppSize.sH20,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.white,
                      width: AppSize.sW2,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.edit_rounded,
                      size: AppSize.sH12,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppMargin.mH4,
              children: [
                Text(
                  LocaleKeys.goodToSee,
                  style: const TextStyle().setSecondryColor.s10.regular,
                ),
                Text(
                  user.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle().setMainTextColor.s16.bold,
                ),
                if (user.phoneNumber.isNotEmpty) const _ProfileSubtitlePill(),
              ],
            ),
          ),
          Container(
            width: AppSize.sW40,
            height: AppSize.sH40,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Center(
              child: Transform(
                alignment: Alignment.center,
                transform: context.isRight
                    ? Matrix4.rotationY(math.pi)
                    : Matrix4.rotationX(math.pi),
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: AppSize.sH14,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    ).onClick(onTap: () => Go.to(const ProfileInfoScreen()));
  }
}

class _ProfileSubtitlePill extends StatelessWidget {
  const _ProfileSubtitlePill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.pW8,
        vertical: AppPadding.pH2,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppCircular.infinity),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppMargin.mW4,
        children: [
          Icon(
            Icons.phone_rounded,
            size: AppSize.sH12,
            color: AppColors.primary,
          ),
          Text(
            UserCubit.instance.user.phoneNumber,
            style: const TextStyle().setPrimaryColor.s11.medium,
          ),
        ],
      ),
    );
  }
}
