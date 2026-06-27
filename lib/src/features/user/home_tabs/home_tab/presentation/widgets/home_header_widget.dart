import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../config/language/locale_keys.g.dart';
import '../../../../../../config/res/config_imports.dart';
import '../../../../../../core/extensions/context_extension.dart';
import '../../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../../core/navigation/navigator.dart';
import '../../../../notifications/presentation/imports/view_imports.dart';
import '../../../../search/presentation/screens/search_screen.dart';

/// Modern hero header band: brand gradient, rounded bottom corners, white
/// content (greeting + notification bell) and a tappable search pill that
/// overlaps into the body at the bottom edge.
class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.viewPaddingOf(context).top;
    return Container(
      // extra bottom padding so the search pill can overlap the body edge.
      padding: EdgeInsetsDirectional.only(
        top: topPadding + 14.h,
        start: 22.w,
        end: 22.w,
        bottom: 30.h,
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
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _GreetingRow(),
          18.szH,
          const _HeroSearchField(),
        ],
      ),
    );
  }
}

class _GreetingRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocaleKeys.homeWelcome,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.white.withValues(alpha: 0.85),
                ),
              ),
              4.szH,
              Text(
                LocaleKeys.homeUserName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.s18.bold.setWhiteColor,
              ),
            ],
          ),
        ),
        const _NotificationBell(),
      ],
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Go.to(const NotificationsScreen()),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.white.withValues(alpha: 0.22),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.notifications_rounded,
                size: 22.r,
                color: AppColors.white,
              ),
            ),
          ),
          PositionedDirectional(
            top: 10.r,
            end: 11.r,
            child: Container(
              width: 9.r,
              height: 9.r,
              decoration: BoxDecoration(
                color: AppColors.forth,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroSearchField extends StatelessWidget {
  const _HeroSearchField();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Go.to(const SearchScreen()),
      child: Container(
        height: 52.h,
        padding: EdgeInsetsDirectional.only(start: 18.w, end: 6.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.infinity),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              size: 22.r,
              color: AppColors.neutral400,
            ),
            12.szW,
            Expanded(
              child: Text(
                LocaleKeys.homeSearchHint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.s13.regular.copyWith(
                  color: AppColors.neutral400,
                ),
              ),
            ),
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius: BorderRadius.circular(AppCircular.infinity),
              ),
              child: Center(
                child: Icon(
                  Icons.tune_rounded,
                  size: 20.r,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
