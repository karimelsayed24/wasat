part of '../imports/view_imports.dart';

class _PresenterListCard extends StatelessWidget {
  const _PresenterListCard({required this.presenter});

  final PresenterEntity presenter;

  void _openProfile() =>
      Go.to(ServicePresenterProfileScreen(presenter: presenter));

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openProfile,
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
            _PresenterAvatar(
              imageUrl: presenter.imageUrl ?? presenter.imageUrls.first,
              onTap: _openProfile,
            ),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    presenter.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyle.s14.bold.setMainTextColor,
                  ),
                  6.szH,
                  _MetaRow(
                    icon: Icons.access_time_rounded,
                    text:
                        '${LocaleKeys.presenterWorkingHoursShort.tr()} : ${presenter.workingHours}',
                  ),
                  4.szH,
                  _MetaRow(
                    icon: Icons.location_on_outlined,
                    text: presenter.location,
                  ),
                ],
              ),
            ),
            8.szW,
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [_RatingPill(rating: presenter.rating)],
            ),
          ],
        ),
      ),
    );
  }
}

class _PresenterAvatar extends StatelessWidget {
  const _PresenterAvatar({required this.imageUrl, required this.onTap});

  final String? imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppCircular.r12);
    if (imageUrl == null || imageUrl!.isEmpty) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 64.w,
          height: 64.h,
          decoration: BoxDecoration(
            color: AppColors.primary50,
            borderRadius: radius,
          ),
          child: Center(
            child: Icon(
              Icons.person_rounded,
              size: 30.r,
              color: AppColors.primary300,
            ),
          ),
        ),
      );
    }
    return CachedImage(
      url: imageUrl!,
      width: 64.w,
      height: 64.h,
      fit: BoxFit.cover,
      borderRadius: radius,
      onTap: onTap,
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 14.r, color: AppColors.warning),
          3.szW,
          Text(
            rating.toStringAsFixed(1),
            style: context.textStyle.s12.bold.copyWith(
              color: AppColors.primary700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.r, color: AppColors.greyDarkActive),
        6.szW,
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyle.s11.regular.copyWith(
              color: AppColors.neutral600,
            ),
          ),
        ),
      ],
    );
  }
}
