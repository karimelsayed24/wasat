part of '../imports/view_imports.dart';

class _HomeHeroOfferWidget extends StatelessWidget {
  const _HomeHeroOfferWidget();

  @override
  Widget build(BuildContext context) {
    void openOffer() => Go.to(
      AppointmentScreen(presenterName: LocaleKeys.homeHeroOfferTitle),
    );
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppCircular.r20),
          child: SizedBox(
            height: 140.h,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CachedImage(
                  url:
                      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=800',
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(AppCircular.r20),
                  onTap: openOffer,
                ),
                IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppCircular.r20),
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [
                          AppColors.primary900.withValues(alpha: 0.85),
                          AppColors.primary800.withValues(alpha: 0.35),
                        ],
                      ),
                    ),
                  ),
                ),
                IgnorePointer(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          LocaleKeys.homeHeroOfferTitle,
                          style: context.textStyle.s16.bold.setWhiteColor,
                        ),
                        Text(
                          LocaleKeys.homeHeroOfferDesc,
                          textAlign: TextAlign.right,
                          style: context.textStyle.s12.regular.setWhiteColor,
                        ),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(
                                AppCircular.r12,
                              ),
                              boxShadow: [AppColors.containerShadow],
                            ),
                            child: Text(
                              LocaleKeys.homeHeroOfferAction,
                              style: context.textStyle.s12.medium.setWhiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        10.szH,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const _Dot(active: false),
            6.szW,
            const _Dot(active: true),
          ],
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 16.w : 6.w,
      height: 6.h,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.neutral100,
        borderRadius: BorderRadius.circular(3.r),
      ),
    );
  }
}
