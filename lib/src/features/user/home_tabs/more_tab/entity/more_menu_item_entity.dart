import 'package:flutter/material.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../shared/complains/presentation/imports/view_imports.dart';
import '../../../../shared/contact_us/presentation/widgets/contact_us_sheet.dart';
import '../../../../shared/profile/presentation/screens/profile_info_screen.dart';
import '../../../../shared/settings/presentation/imports/view_imports.dart';
import '../../../../shared/static_pages/entity/static_pages_enum.dart';
import '../../../../shared/static_pages/presentation/imports/view_imports.dart';
import '../../../chat/presentation/imports/view_imports.dart';
import '../../../inquiries/presentation/imports/add_inquiry_imports.dart';
import '../presentation/imports/view_imports.dart';

class MoreItemEntity {
  final String title;
  final Widget icon;
  final VoidCallback onTap;
  final bool disableArrow;
  final bool useSwitch;

  MoreItemEntity({
    required this.title,
    required this.icon,
    required this.onTap,
    this.disableArrow = false,
    this.useSwitch = false,
  });

  static List<MoreItemEntity> get menuItems => [
    MoreItemEntity(
      title: LocaleKeys.profile,
      icon: AppAssets.svg.appSvg.userCircle.svg(
        // color: AppColors.greyDark,
      ),
      onTap: () => Go.to(const ProfileInfoScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.conversations,
      icon: AppAssets.svg.appSvg.message.svg(
        fit: BoxFit.contain,
      ),
      onTap: () => Go.to(const ChatListScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreSendInquiry,
      icon:  AppAssets.svg.appSvg.question.svg(),
      onTap: () => Go.to(const AddInquiryScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreContactUs,
      icon: AppAssets.svg.appSvg.contactUs.svg(),
      onTap: () => ContactUsSheet.show(Go.context),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreComplaintsFiled,
      icon: AppAssets.svg.appSvg.reporter.svg(),
      onTap: () => Go.to(const ComplainsScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreSettingsLabel,
      icon: AppAssets.svg.appSvg.setting.svg(),
      onTap: () => Go.to(const SettingsScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreTermsConditions,
      icon: AppAssets.svg.appSvg.documents.svg(),
      onTap: () => Go.to(
        const StaticPagesScreen(
          pageType: StaticPageTypeEnum.termsAndConditions,
        ),
      ),
    ),
    MoreItemEntity(
      title: LocaleKeys.logout,
      icon: AppAssets.svg.appSvg.logoutSvg.svg(),
      onTap: () async => await logOut(),
    ),
  ];
}
