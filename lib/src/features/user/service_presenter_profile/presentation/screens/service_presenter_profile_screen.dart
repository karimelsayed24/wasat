import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../contracts/presentation/screens/contracts_screen.dart';
import '../../../home_tabs/service_presenter_tab/entity/presenter_entity.dart';
import '../../../request_service/presentation/screens/request_service_screen.dart';
import '../widgets/rate_sheet.dart';
import '../widgets/report_sheet.dart';

class ServicePresenterProfileScreen extends StatelessWidget {
  const ServicePresenterProfileScreen({super.key, required this.presenter});

  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),

                padding: EdgeInsetsDirectional.only(bottom: 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ProfileHeader(presenter: presenter),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 16.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          16.szH,
                          const _AboutSection(),
                          16.szH,
                          _PortfolioSection(images: presenter.imageUrls),
                          16.szH,
                          _ReviewsSection(presenter: presenter),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _RequestServiceBar(presenter: presenter),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 38.r,
        height: 38.r,
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          boxShadow: [AppColors.containerShadow],
        ),
        child: Center(
          child: Icon(icon, size: 20.r, color: AppColors.main),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// IDENTITY
// ---------------------------------------------------------------------------
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.presenter});

  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.viewPaddingOf(context).top;
    return Container(
      padding: EdgeInsetsDirectional.only(
        top: topPadding + 12.h,
        start: 20.w,
        end: 20.w,
        bottom: 26.h,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.main, AppColors.primary600, AppColors.primary],
          stops: [0.0, 0.55, 1.0],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
        borderRadius: BorderRadiusDirectional.only(
          bottomStart: Radius.circular(AppCircular.r40),
          bottomEnd: Radius.circular(AppCircular.r40),
        ),
      ),
      child: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: _CircleIconButton(
              icon: Icons.arrow_forward_rounded,
              onTap: () => Go.back(),
            ),
          ),
          6.szH,
          Container(
            width: 100.r,
            height: 100.r,
            padding: EdgeInsets.all(3.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 2.5),
            ),
            child: ClipOval(
              child: presenter.imageUrl != null
                  ? CachedImage(
                      url: presenter.imageUrl!,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.zero,
                      bgColor: AppColors.white.withValues(alpha: 0.2),
                    )
                  : Container(
                      color: AppColors.white.withValues(alpha: 0.2),
                      child: Center(
                        child: Icon(
                          Icons.person_rounded,
                          size: 44.r,
                          color: AppColors.white,
                        ),
                      ),
                    ),
            ),
          ),
          14.szH,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  presenter.name,
                  textAlign: TextAlign.center,
                  style: context.textStyle.s18.bold.setWhiteColor,
                ),
              ),
              6.szW,
              Icon(Icons.verified_rounded, size: 18.r, color: AppColors.white),
            ],
          ),
          14.szH,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _HeaderPill(
                icon: Icons.star_rounded,
                iconColor: AppColors.warning,
                text: presenter.rating.toStringAsFixed(1),
              ),
              10.szW,
              _HeaderPill(
                icon: Icons.workspace_premium_rounded,
                iconColor: AppColors.white,
                text: '128 ${LocaleKeys.profileCompletedOrders}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Translucent white pill used on the gradient profile header.
class _HeaderPill extends StatelessWidget {
  const _HeaderPill({
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  final IconData icon;
  final Color iconColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppCircular.r20),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.r, color: iconColor),
          5.szW,
          Text(
            text,
            style: context.textStyle.s12.semiBold.setWhiteColor,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ABOUT
// ---------------------------------------------------------------------------
class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionHeader(title: LocaleKeys.profileAboutTitle),
          10.szH,
          Text(
            LocaleKeys.presenterOfferDesc,
            textAlign: TextAlign.start,
            style: context.textStyle.s12.regular.copyWith(
              color: AppColors.neutral600,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PORTFOLIO
// ---------------------------------------------------------------------------
class _PortfolioSection extends StatelessWidget {
  const _PortfolioSection({required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionHeader(title: LocaleKeys.profilePortfolioTitle),
          12.szH,
          if (images.isEmpty)
            Container(
              height: 110.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary50,
                borderRadius: BorderRadius.circular(AppCircular.r12),
              ),
              child: Icon(
                Icons.photo_library_outlined,
                size: 40.r,
                color: AppColors.neutral400,
              ),
            )
          else
            SizedBox(
              height: 110.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                separatorBuilder: (_, _) => 10.szW,
                itemBuilder: (_, i) => CachedImage(
                  url: images[i],
                  width: 140.w,
                  height: 110.h,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(AppCircular.r12),
                  bgColor: AppColors.primary50,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// REVIEWS
// ---------------------------------------------------------------------------
class _ReviewsSection extends StatelessWidget {
  const _ReviewsSection({required this.presenter});

  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: _SectionHeader(
                  title: LocaleKeys.presenterReviewsTitle,
                ),
              ),
              _SoftActionChip(
                label: LocaleKeys.presenterRate,
                icon: Icons.star_rounded,
                color: AppColors.primary,
                onTap: () => RateSheet.show(context, presenter: presenter),
              ),
              8.szW,
              _SoftActionChip(
                label: LocaleKeys.presenterReport,
                icon: Icons.flag_rounded,
                color: AppColors.error,
                onTap: () => ReportSheet.show(context),
              ),
            ],
          ),
          14.szH,
          _ReviewTile(
            name: 'علاء بن علي',
            rating: 4,
            body: LocaleKeys.profileReviewHighQuality,
          ),
          10.szH,
          _ReviewTile(
            name: 'سارة محمد',
            rating: 5,
            body: LocaleKeys.profileReviewAmazing,
          ),
          10.szH,
          _ReviewTile(
            name: 'منى خالد',
            rating: 5,
            body: LocaleKeys.profileReviewWonderful,
          ),
        ],
      ),
    );
  }
}

class _SoftActionChip extends StatelessWidget {
  const _SoftActionChip({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 10.w,
          vertical: 4.h,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppCircular.r20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12.r, color: color),
            4.szW,
            Text(
              label,
              style: context.textStyle.s11.medium.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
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
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(AppCircular.r12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34.r,
            height: 34.r,
            decoration: const BoxDecoration(
              color: AppColors.primary50,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.person_rounded,
                size: 18.r,
                color: AppColors.primary,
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
                        name,
                        textAlign: TextAlign.start,
                        style: context.textStyle.s12.semiBold.setMainTextColor,
                      ),
                    ),
                    8.szW,
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 13.r,
                          color: AppColors.warning,
                        ),
                        3.szW,
                        Text(
                          '$rating',
                          style: context.textStyle.s11.semiBold.copyWith(
                            color: AppColors.neutral700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                6.szH,
                Text(
                  body,
                  textAlign: TextAlign.start,
                  style: context.textStyle.s11.regular.copyWith(
                    color: AppColors.neutral600,
                    height: 1.5,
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

// ---------------------------------------------------------------------------
// BOTTOM BAR
// ---------------------------------------------------------------------------
class _RequestServiceBar extends StatelessWidget {
  const _RequestServiceBar({required this.presenter});

  final PresenterEntity presenter;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [AppColors.containerShadow],
      ),
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 16.h),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: LoadingButton(
                title: LocaleKeys.profileRequestService,
                borderRadius: AppCircular.r16,
                onTap: () async {
                  await Go.to(
                    RequestServiceScreen(providerName: presenter.name),
                  );
                },
              ),
            ),
            10.szW,
            Expanded(
              flex: 2,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Go.to(
                  ContractsScreen(providerName: presenter.name),
                ),
                child: Container(
                  height: 46.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    borderRadius: BorderRadius.circular(AppCircular.r16),
                    border: Border.all(color: AppColors.primary100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.description_rounded,
                        size: 18.r,
                        color: AppColors.primary,
                      ),
                      6.szW,
                      Text(
                        LocaleKeys.profileCreateContract,
                        style: context.textStyle.s13.bold.copyWith(
                          color: AppColors.primary700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SHARED
// ---------------------------------------------------------------------------
class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: child,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 16.h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppCircular.r8),
          ),
        ),
        8.szW,
        Text(
          title,
          style: context.textStyle.s14.bold.setMainTextColor,
        ),
      ],
    );
  }
}
