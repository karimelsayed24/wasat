part of '../imports/view_imports.dart';

class _AddBookingProviderCard extends StatelessWidget {
  const _AddBookingProviderCard({required this.provider});

  final AddBookingProviderEntity provider;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(AppointmentScreen(presenterName: provider.name)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppCircular.r16),
          boxShadow: [AppColors.containerShadow],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    textAlign: TextAlign.right,
                    style: context.textStyle.s14.medium.copyWith(
                      color: AppColors.neutral800,
                    ),
                  ),
                  8.szH,
                  _ProviderInfoRow(
                    icon: Icons.phone_outlined,
                    text: provider.phone,
                  ),
                  6.szH,
                  _ProviderInfoRow(
                    icon: Icons.location_on_outlined,
                    text: provider.location,
                  ),
                ],
              ),
            ),
            Divider(
              height: 1.h,
              thickness: 1,
              color: AppColors.border,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        provider.serviceTitle,
                        textAlign: TextAlign.right,
                        style: context.textStyle.s14.regular.copyWith(
                          color: AppColors.neutral700,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primary700.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(AppCircular.r20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${provider.price}',
                              style: context.textStyle.s12.bold.copyWith(
                                color: AppColors.primary700,
                              ),
                            ),
                            4.szW,
                            AppAssets.svg.appSvg.ryal.svg(
                              width: 11.w,
                              height: 12.h,
                              colorFilter: const ColorFilter.mode(
                                AppColors.primary700,
                                BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  6.szH,
                  Text(
                    provider.serviceDescription,
                    textAlign: TextAlign.right,
                    style: context.textStyle.s12.regular.copyWith(
                      color: AppColors.neutral600,
                      height: 1.25,
                    ),
                  ),
                  10.szH,
                  _ImageCarouselPlaceholder(images: provider.images),
                  12.szH,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProviderInfoRow extends StatelessWidget {
  const _ProviderInfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(icon, size: 16.r, color: AppColors.primary500),

        8.szW,
        Text(
          text,
          style: context.textStyle.s14.regular.copyWith(
            color: AppColors.neutral700,
          ),
        ),
      ],
    );
  }
}

class _ImageCarouselPlaceholder extends StatelessWidget {
  const _ImageCarouselPlaceholder({required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 138.h,
      decoration: BoxDecoration(
        color: AppColors.border,
        borderRadius: BorderRadius.circular(AppCircular.r12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (images.isNotEmpty)
            Positioned.fill(
              child: CachedImage(
                url: images.first,
                fit: BoxFit.cover,
                onTap: () {},
              ),
            ),
          PositionedDirectional(
            top: 51.h,
            start: 8.w,
            child: _CarouselArrow(
              icon: context.isRight
                  ? Icons.chevron_left_rounded
                  : Icons.chevron_right_rounded,
            ),
          ),
          PositionedDirectional(
            top: 51.h,
            end: 8.w,
            child: _CarouselArrow(
              icon: context.isRight
                  ? Icons.chevron_right_rounded
                  : Icons.chevron_left_rounded,
            ),
          ),
          PositionedDirectional(
            bottom: 8.h,
            start: 0,
            end: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8.r,
                  height: 8.r,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                ),
                6.szW,
                Container(
                  width: 16.w,
                  height: 8.r,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(4.r),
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

class _CarouselArrow extends StatelessWidget {
  const _CarouselArrow({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.r,
      height: 36.r,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Icon(icon, size: 18.r, color: AppColors.neutral800),
      ),
    );
  }
}
