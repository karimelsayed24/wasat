part of '../imports/view_imports.dart';

class OfferDetailsScreen extends StatelessWidget {
  const OfferDetailsScreen({
    super.key,
    required this.title,
    required this.description,
    this.thumbnail,
  });

  final String title;
  final String description;
  final String? thumbnail;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.greyLight,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              12.szH,
              InnerAppBar(
                title: LocaleKeys.offerDetailsTitle,
                showNotification: false,
              ),
              20.szH,
              _OfferDetailsCard(
                title: title,
                description: description,
                thumbnail: thumbnail,
              ),
              const Spacer(),
              _BookButton(presenterName: title),
              20.szH,
            ],
          ),
        ),
      ),
    );
  }
}

class _OfferDetailsCard extends StatelessWidget {
  const _OfferDetailsCard({
    required this.title,
    required this.description,
    this.thumbnail,
  });

  final String title;
  final String description;
  final String? thumbnail;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      padding: EdgeInsets.all(AppPadding.pW16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _OfferThumbnail(thumbnail: thumbnail),
          14.szH,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary600.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppCircular.r20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppAssets.svg.appSvg.ryal.svg(
                      width: 14.r,
                      height: 15.r,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary600,
                        BlendMode.srcIn,
                      ),
                    ),
                    4.szW,
                    Text(
                      LocaleKeys.offerDetailsSamplePrice,
                      style: context.textStyle.s16.semiBold.copyWith(
                        color: AppColors.primary600,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Text(
                  title,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyle.s14.semiBold.copyWith(
                    color: AppColors.secondary800,
                  ),
                ),
              ),
            ],
          ),
          12.szH,
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              description,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.neutral600,
                height: 1.4,
              ),
            ),
          ),
          14.szH,
          Container(height: 1.h, color: AppColors.border),
          12.szH,
          _DateMetaRow(
            label: LocaleKeys.offerDetailsCreatedLabel,
            value: LocaleKeys.offerDetailsSampleDate,
          ),
          8.szH,
          _DateMetaRow(
            label: LocaleKeys.offerDetailsExpiryLabel,
            value: LocaleKeys.offerDetailsSampleDate,
          ),
        ],
      ),
    );
  }
}

class _OfferThumbnail extends StatelessWidget {
  const _OfferThumbnail({this.thumbnail});

  final String? thumbnail;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppCircular.r8),
      child: thumbnail != null
          ? CachedImage(
              url: thumbnail!,
              height: 150.h,
              width: double.infinity,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(AppCircular.r8),
            )
          : Container(
              height: 150.h,
              color: AppColors.greyLightActive,
              alignment: Alignment.center,
              child: Icon(
                Icons.image_rounded,
                size: 48.r,
                color: AppColors.neutral400,
              ),
            ),
    );
  }
}

class _DateMetaRow extends StatelessWidget {
  const _DateMetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '$label $value',
          style: context.textStyle.s12.regular.copyWith(
            color: AppColors.greyDarkHover,
          ),
        ),
        5.szW,
        AppAssets.svg.appSvg.calendar.svg(
          width: 15.r,
          height: 15.r,
          colorFilter: const ColorFilter.mode(
            AppColors.greyDarkHover,
            BlendMode.srcIn,
          ),
        ),
      ],
    );
  }
}

class _BookButton extends StatelessWidget {
  const _BookButton({required this.presenterName});

  final String presenterName;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(AppointmentScreen(presenterName: presenterName)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        height: 52.h,
        decoration: BoxDecoration(
          color: AppColors.primary600,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          boxShadow: [AppColors.containerShadow],
        ),
        alignment: Alignment.center,
        child: Text(
          LocaleKeys.profileBookAction,
          style: context.textStyle.s14.semiBold.setWhiteColor,
        ),
      ),
    );
  }
}
