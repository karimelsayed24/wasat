import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/inner_app_bar.dart';
import '../../../appointment/presentation/screens/appointment_screen.dart';
import '../../../consultation_chat/presentation/screens/consultation_chat_screen.dart';
import '../../../inquiries/presentation/imports/add_inquiry_imports.dart';
import '../../../offers/presentation/imports/view_imports.dart';
import '../../../home_tabs/service_presenter_tab/entity/presenter_entity.dart';
import '../widgets/rate_sheet.dart';
import '../widgets/report_sheet.dart';

class ServicePresenterProfileScreen extends StatelessWidget {
  const ServicePresenterProfileScreen({super.key, required this.presenter});

  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              12.szH,
              const InnerAppBar(showSearch: true),
              16.szH,
              _PresenterHero(presenter: presenter),
              16.szH,
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _OffersStrip(),
                      18.szH,
                      _ReviewsHeader(presenter: presenter),
                      8.szH,
                      _ReviewCard(
                        name: 'علاء بن علي',
                        rating: 4,
                        body: LocaleKeys.profileReviewHighQuality,
                      ),
                      8.szH,
                      _ReviewCard(
                        name: 'سارة محمد',
                        rating: 5,
                        body: LocaleKeys.profileReviewAmazing,
                      ),
                      8.szH,
                      _ReviewCard(
                        name: 'منى خالد',
                        rating: 5,
                        body: LocaleKeys.profileReviewWonderful,
                      ),
                      16.szH,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PresenterHero extends StatelessWidget {
  const _PresenterHero({required this.presenter});
  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PresenterImagesCarousel(images: presenter.imageUrls),
        12.szH,

        _ActionsRow(presenter: presenter),

        8.szH,
        const _IconRow(
          icon: Icons.location_on_outlined,
          text: 'طريق أنس بن مالك، حيّ الملقا، الرياض 13524',
        ),

        6.szH,
        _IconRow(
          icon: Icons.access_time,
          text: LocaleKeys.presenterWorkingHours,
        ),
      ],
    );
  }
}

class _PresenterImagesCarousel extends StatefulWidget {
  const _PresenterImagesCarousel({required this.images});

  final List<String> images;

  @override
  State<_PresenterImagesCarousel> createState() =>
      _PresenterImagesCarouselState();
}

class _PresenterImagesCarouselState extends State<_PresenterImagesCarousel> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: SizedBox(
            height: 170.h,
            child: widget.images.isEmpty
                ? Container(
                    color: AppColors.grey1,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.storefront,
                      size: 60.r,
                      color: AppColors.neutral400,
                    ),
                  )
                : PageView.builder(
                    controller: _controller,
                    itemCount: widget.images.length,
                    onPageChanged: (i) => setState(() => _index = i),
                    itemBuilder: (_, i) => Container(
                      color: AppColors.grey1,
                      child: Image.network(
                        widget.images[i],
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.storefront,
                          size: 60.r,
                          color: AppColors.neutral400,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
        if (widget.images.length > 1) ...[
          10.szH,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.images.length; i++) ...[
                if (i > 0) 6.szW,
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: _index == i ? 16.w : 6.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: _index == i
                        ? AppColors.primary
                        : AppColors.neutral400,
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _IconRow extends StatelessWidget {
  const _IconRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16.r, color: AppColors.main),
        6.szW,

        Expanded(
          child: Text(
            text,
            textAlign: TextAlign.right,
            style: context.textStyle.s11.regular.copyWith(
              color: AppColors.greyDarkActive,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionsRow extends StatelessWidget {
  const _ActionsRow({required this.presenter});
  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          presenter.name,
          textAlign: TextAlign.right,
          style: context.textStyle.s14.bold.setMainTextColor,
        ),
        8.szW,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.star, size: 14.r, color: AppColors.primary),
            4.szW,

            Text(
              presenter.rating.toStringAsFixed(1),
              style: context.textStyle.s12.medium.setMainTextColor,
            ),
          ],
        ),
        const Spacer(),
         _ActionPill(
          icon: AppAssets.svg.appSvg.question.svg(
            color: AppColors.primary,
            fit: BoxFit.contain,
          ),
          onTap: () {
            Go.to(const PrivateInquiryScreen());
          },
        ),
        8.szW,
        _ActionPill(
          icon: AppAssets.svg.appSvg.message.svg(
            color: AppColors.primary,

            fit: BoxFit.contain,
          ),
          onTap: () =>
              Go.to(ConsultationChatScreen(presenterName: presenter.name)),
        ),
        8.szW,
        _ActionPill(
          icon: AppAssets.svg.appSvg.call.svg(
            color: AppColors.primary,
            fit: BoxFit.contain,
          ),
          onTap: () {},
        ),
      ],
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({required this.icon, required this.onTap});
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 30.r,
        height: 30.r,
        padding: EdgeInsets.all(6.r),
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: BorderRadius.circular(10.r),
        ),

        child: icon,
      ),
    );
  }
}

class _OffersStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (_, _) => 8.szW,
        itemBuilder: (_, _) => _OfferTile(),
      ),
    );
  }
}

class _OfferTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(
        OfferDetailsScreen(
          title: LocaleKeys.presenterOfferLabel,
          description: LocaleKeys.presenterOfferDesc,
        ),
      ),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 160.w,
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: AppColors.neutral50,
          borderRadius: BorderRadius.circular(12.r),
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(7.r),
            child: Container(
              height: 88.h,
              color: AppColors.grey1,
              child: Icon(
                Icons.shopping_basket_outlined,
                size: 32.r,
                color: AppColors.neutral400,
              ),
            ),
          ),
          8.szH,
          Text(
            LocaleKeys.presenterOfferLabel,
            textAlign: TextAlign.right,
            style: context.textStyle.s12.medium.setPrimaryColor,
          ),
          4.szH,
          Text(
            LocaleKeys.presenterOfferDesc,
            textAlign: TextAlign.right,
            style: context.textStyle.s10.regular.copyWith(
              color: AppColors.greyDarkActive,
            ),
          ),
          4.szH,
          Text(
            '${LocaleKeys.presenterPriceLabel} : 30 ر.س',
            textAlign: TextAlign.right,
            style: context.textStyle.s11.regular.copyWith(
              color: AppColors.neutral700,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              GestureDetector(
                onTap: () => Go.to(
                  AppointmentScreen(
                    presenterName: LocaleKeys.presenterOfferLabel,
                  ),
                ),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  height: 26.h,
                  width: 80.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary700,
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    LocaleKeys.profileBookAction,
                    style: context.textStyle.s11.medium.setWhiteColor,
                  ),
                ),
              ),
              // Spacer(),

            ],
          ),
        ],
      ),
      ),
    );
  }
}

class _ReviewsHeader extends StatelessWidget {
  const _ReviewsHeader({required this.presenter});

  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          LocaleKeys.presenterReviewsTitle,
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.secondary700,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => RateSheet.show(context, presenter: presenter),
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.primary100,
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LocaleKeys.presenterRate,
                  style: context.textStyle.s11.medium.setPrimaryColor,
                ),
                4.szW,
                Icon(Icons.star_border, size: 12.r, color: AppColors.primary),
              ],
            ),
          ),
        ),
        8.szW,
        GestureDetector(
          onTap: () => ReportSheet.show(context),
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.errorBackground.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LocaleKeys.presenterReport,
                  style: context.textStyle.s11.medium.copyWith(
                    color: AppColors.error,
                  ),
                ),
                4.szW,
                Icon(
                  Icons.report_gmailerrorred,
                  size: 12.r,
                  color: AppColors.error,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.name,
    required this.rating,
    required this.body,
  });
  final String name;
  final int rating;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border, width: 0.6),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28.r,
            height: 28.r,
            decoration: BoxDecoration(
              color: AppColors.grey1,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Icon(
              Icons.person_outline,
              size: 16.r,
              color: AppColors.neutral400,
            ),
          ),
          12.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s11.medium.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
                4.szH,
                Text(
                  body,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s11.regular.copyWith(
                    color: AppColors.greyDarkHover,
                  ),
                ),
              ],
            ),
          ),
          8.szW,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.star, size: 12.r, color: AppColors.primary),
              4.szW,

              Text(
                '$rating',
                style: context.textStyle.s11.medium.copyWith(
                  color: AppColors.secondary800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
