part of '../imports/view_imports.dart';

/// Horizontal PageView of rounded promo banners with a dots indicator.
class _HomeBannersSection extends StatefulWidget {
  const _HomeBannersSection();

  @override
  State<_HomeBannersSection> createState() => _HomeBannersSectionState();
}

class _HomeBannersSectionState extends State<_HomeBannersSection> {
  final PageController _controller = PageController(viewportFraction: 0.9);
  int _current = 0;

  static const List<String> _banners = [
    'https://images.unsplash.com/photo-1542838132-92c53300491e?w=800',
    'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=800',
    'https://images.unsplash.com/photo-1626785774573-4b799315345d?w=800',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void openOffer() => HomeParams.instance.updateNavValue(1);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 158.h,
          child: PageView.builder(
            controller: _controller,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (_, i) => _BannerCard(
              url: _banners[i],
              onTap: openOffer,
            ),
          ),
        ),
        12.szH,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _banners.length; i++) ...[
              _Dot(active: i == _current),
              if (i < _banners.length - 1) 6.szW,
            ],
          ],
        ),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  const _BannerCard({required this.url, required this.onTap});

  final String url;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 6.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppCircular.r20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedImage(
              url: url,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(AppCircular.r20),
              onTap: onTap,
            ),
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppCircular.r20),
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerEnd,
                    end: AlignmentDirectional.centerStart,
                    colors: [
                      AppColors.main.withValues(alpha: 0.85),
                      AppColors.primary700.withValues(alpha: 0.30),
                    ],
                  ),
                ),
              ),
            ),
            IgnorePointer(
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 20.w,
                  vertical: 18.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        LocaleKeys.homeHeroOfferTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyle.s18.bold.setWhiteColor,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        LocaleKeys.homeHeroOfferDesc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyle.s12.regular.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 16.w,
                        vertical: 9.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppCircular.infinity),
                      ),
                      child: Text(
                        LocaleKeys.homeHeroOfferAction,
                        style: context.textStyle.s12.bold.setPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: active ? 18.w : 6.w,
      height: 6.h,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.neutral100,
        borderRadius: BorderRadius.circular(AppCircular.infinity),
      ),
    );
  }
}
