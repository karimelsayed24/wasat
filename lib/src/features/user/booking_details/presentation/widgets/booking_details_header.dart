part of '../imports/view_imports.dart';

class _BookingDetailsHeader extends StatelessWidget {
  const _BookingDetailsHeader({this.thumbnail});

  final String? thumbnail;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 288.h,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: AppColors.neutral800,
              child: thumbnail != null
                  ? CachedImage(
                      url: thumbnail!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 288.h,
                      onTap: () {},
                    )
                  : null,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.35),
                    Colors.black.withValues(alpha: 0.62),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingDetailsAppBar extends StatelessWidget {
  const _BookingDetailsAppBar();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 0),
        child: InnerAppBar(
          iconColor: AppColors.white,
          onBack: () => Go.back(),
        ),
      ),
    );
  }
}
