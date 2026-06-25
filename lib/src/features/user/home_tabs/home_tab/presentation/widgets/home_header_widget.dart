import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../config/language/locale_keys.g.dart';
import '../../../../../../config/res/assets.gen.dart';
import '../../../../../../config/res/config_imports.dart';
import '../../../../../../core/extensions/context_extension.dart';
import '../../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../../core/navigation/navigator.dart';
import '../../../../localization/presentation/screens/localization_screen.dart';
import '../../../../notifications/presentation/imports/view_imports.dart';
import '../../../../search/presentation/screens/search_screen.dart';
import 'home_header_icon_button.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.viewPaddingOf(context).top;
    return Container(
      height: 102.h + topPadding,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.secondary800, AppColors.primary700],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(AppCircular.r20),
          bottomRight: Radius.circular(AppCircular.r20),
        ),
        boxShadow: [AppColors.containerShadow],
      ),
      padding: EdgeInsets.only(top: topPadding),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  LocaleKeys.homeWelcome,
                  style: context.textStyle.s14.bold.copyWith(
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: 5.h),
                GestureDetector(
                  onTap: () => Go.to(const LocalizationScreen()),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 20.r,
                        color: AppColors.white,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        LocaleKeys.homeUserName,
                        style: context.textStyle.s12.medium.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            AppAssets.svg.appSvg.appLogo.image(fit: BoxFit.contain),
            const Spacer(),
            HomeHeaderIconButton(
              icon: AppAssets.svg.appSvg.search.svg(),
              onTap: () => Go.to(const SearchScreen()),
            ),
            SizedBox(width: 17.w),
            HomeHeaderIconButton(
              icon: AppAssets.svg.appSvg.notification.svg(),
              badgeCount: 4,
              onTap: () => Go.to(const NotificationsScreen()),
            ),
          ],
        ),
      ),
    );
  }
}
