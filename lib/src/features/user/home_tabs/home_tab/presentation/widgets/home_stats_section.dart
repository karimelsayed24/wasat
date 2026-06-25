part of '../imports/view_imports.dart';

class _HomeStatsSection extends StatelessWidget {
  const _HomeStatsSection();

  @override
  Widget build(BuildContext context) {
    final stats = <_StatData>[
      _StatData(
        title: LocaleKeys.homeStatsBookings,
        count: 40,
        background: AppAssets.svg.appSvg.servicesBackground,
        onTap: () => HomeParams.instance.updateNavValue(3),
      ),
      _StatData(
        title: LocaleKeys.homeStatsInquiries,
        count: 40,
        background: AppAssets.svg.appSvg.questionBackground,
        onTap: () => Go.to(const InquiriesScreen()),
      ),
      _StatData(
        title: LocaleKeys.homeStatsClientOffers,
        count: 40,
        background: AppAssets.svg.appSvg.offerBackground,
        onTap: () => Go.to(const OffersScreen()),
      ),
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 26.w),
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        children: [
          for (var i = 0; i < stats.length; i++) ...[
            _BannerStatCard(stat: stats[i]),
            if (i < stats.length - 1) 12.szH,
          ],
        ],
      ),
    );
  }
}

class _StatData {
  final String title;
  final int count;
  final SvgGenImage background;
  final void Function()? onTap;

  const _StatData({
    required this.title,
    required this.count,
    required this.background,
    this.onTap,
  });
}

class _BannerStatCard extends StatelessWidget {
  const _BannerStatCard({required this.stat});

  final _StatData stat;

  @override
  Widget build(BuildContext context) {
    final bannerHeight = 66.h;
    return GestureDetector(
      onTap: stat.onTap,
      child: SizedBox(
        height: bannerHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              right: -40.w,
              child: stat.background.svg(fit: BoxFit.fill),
            ),
            PositionedDirectional(
              start: 56.w,
              end: 28.w,
              top: 0,
              bottom: 10,
              child: Row(
                children: [
                  Text(
                    stat.title,
                    style: context.textStyle.s16.medium.setWhiteColor,
                  ),
                  const Spacer(),
                  Text(
                    '${stat.count}',
                    style: context.textStyle.s16.medium.setWhiteColor,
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
