part of '../imports/view_imports.dart';

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.item});

  final OfferEntity item;

  void _openDetails() {
    Go.to(
      OfferDetailsScreen(
        title: item.providerName,
        description: item.description,
        thumbnail: item.thumbnail,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openDetails,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(AppPadding.pW12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppCircular.r8),
              child: item.thumbnail != null
                  ? CachedImage(
                      url: item.thumbnail!,
                      width: 76.w,
                      height: 76.h,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(AppCircular.r8),
                      onTap: _openDetails,
                    )
                  : Container(
                      width: 76.w,
                      height: 76.h,
                      color: AppColors.greyLightActive,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.image_rounded,
                        size: 28.r,
                        color: AppColors.neutral400,
                      ),
                    ),
            ),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.providerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyle.s14.semiBold.copyWith(
                            color: AppColors.secondary800,
                          ),
                        ),
                      ),
                      8.szW,
                      Icon(
                        item.saved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 18.r,
                        color: item.saved
                            ? AppColors.primary600
                            : AppColors.neutral400,
                      ),
                    ],
                  ),
                  6.szH,
                  Text(
                    item.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyle.s12.regular.copyWith(
                      color: AppColors.neutral600,
                      height: 1.35,
                    ),
                  ),
                  10.szH,
                  Row(
                    children: [
                      _SoftPill(
                        icon: Icons.schedule_rounded,
                        label: item.duration,
                        accent: AppColors.primary600,
                      ),
                      const Spacer(),
                      _BookChip(label: LocaleKeys.presenterBook),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoftPill extends StatelessWidget {
  const _SoftPill({
    required this.label,
    required this.accent,
    this.icon,
  });

  final String label;
  final Color accent;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14.r, color: accent),
            4.szW,
          ],
          Text(
            label,
            style: context.textStyle.s10.semiBold.copyWith(color: accent),
          ),
        ],
      ),
    );
  }
}

class _BookChip extends StatelessWidget {
  const _BookChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppCircular.r20),
      onTap: () {
        Go.to(const AppointmentScreen(presenterName: ''));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: AppColors.primary600,
          borderRadius: BorderRadius.circular(AppCircular.r20),
        ),
        alignment: Alignment.center,
        child: Text(label, style: context.textStyle.s12.medium.setWhiteColor),
      ),
    );
  }
}
