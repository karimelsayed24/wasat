part of '../imports/view_imports.dart';

/// "Top rated providers" section — a horizontal list of provider cards
/// (image on top, name, rating, location). Tapping a card opens the profile.
class _HomeTopProvidersSection extends StatelessWidget {
  const _HomeTopProvidersSection();

  /// Top 5 providers by rating (descending).
  static List<PresenterEntity> get _providers {
    final list = [...PresenterEntity.mock]
      ..sort((a, b) => b.rating.compareTo(a.rating));
    return list.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    final providers = _providers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: _SectionHeader(
            title: LocaleKeys.homeTopRated,
            onSeeAll: () => HomeParams.instance.updateNavValue(1),
          ),
        ),
        14.szH,
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          itemCount: providers.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (_, i) => _TopProviderCard(provider: providers[i]),
        ),
      ],
    );
  }
}

class _TopProviderCard extends StatelessWidget {
  const _TopProviderCard({required this.provider});

  final PresenterEntity provider;

  void _openProfile() =>
      Go.to(ServicePresenterProfileScreen(presenter: provider));

  @override
  Widget build(BuildContext context) {
    final image = provider.imageUrl ?? provider.imageUrls.first;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _openProfile,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CachedImage(
                  url: image,
                  fit: BoxFit.cover,
                  height: 110.h,
                  width: double.infinity,
                  borderRadius: BorderRadius.zero,
                  onTap: _openProfile,
                  placeHolder: Container(
                    height: 140.h,
                    width: double.infinity,
                    color: AppColors.primary50,
                    child: Center(
                      child: Icon(
                        Icons.person_rounded,
                        size: 36.r,
                        color: AppColors.primary300,
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 8.h,
                  start: 8.w,
                  child: _RatingPill(rating: provider.rating),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyle.s13.bold.setMainTextColor,
                  ),
                  6.szH,
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 13.r,
                        color: AppColors.greyDarkActive,
                      ),
                      4.szW,
                      Expanded(
                        child: Text(
                          provider.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyle.s11.regular.copyWith(
                            color: AppColors.neutral600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  6.szH,
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: 13.r,
                        color: AppColors.greyDarkActive,
                      ),
                      4.szW,
                      Expanded(
                        child: Text(
                          provider.workingHours,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyle.s11.regular.copyWith(
                            color: AppColors.neutral600,
                          ),
                        ),
                      ),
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

/// Rating pill — star + value badge.
class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r20),
        boxShadow: [AppColors.containerShadow],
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
