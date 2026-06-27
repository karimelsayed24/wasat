import 'package:flutter/material.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../ratings/presentation/screens/ratings_screen.dart';
import '../../../wallet/presentation/screens/wallet_screen.dart';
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
  final bool isDanger;

  MoreItemEntity({
    required this.title,
    required this.icon,
    required this.onTap,
    this.disableArrow = false,
    this.useSwitch = false,
    this.isDanger = false,
  });

  /// Main grouped section: account & general menu items.
  static List<MoreItemEntity> get generalItems => [
    MoreItemEntity(
      title: LocaleKeys.profile,
      icon: AppAssets.svg.appSvg.userCircle.svg(),
      onTap: () => Go.to(const ProfileInfoScreen()),
    ),
 
    MoreItemEntity(
      title: LocaleKeys.moreSendInquiry,
      icon: AppAssets.svg.appSvg.question.svg(),
      onTap: () => Go.to(const AddInquiryScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.walletTitle,
      icon: const Icon(Icons.account_balance_wallet_rounded,
          color: AppColors.primary),
      onTap: () => Go.to(const WalletScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.ratingsTitle,
      icon: const Icon(Icons.star_rounded, color: AppColors.primary),
      onTap: () => Go.to(const RatingsScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreComplaintsFiled,
      icon: AppAssets.svg.appSvg.reporter.svg(),
      onTap: () => Go.to(const ComplainsScreen()),
    ),
  ];

  /// Support & info grouped section.
  static List<MoreItemEntity> get supportItems => [
    MoreItemEntity(
      title: LocaleKeys.moreSettingsLabel,
      icon: AppAssets.svg.appSvg.setting.svg(),
      onTap: () => Go.to(const SettingsScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.moreContactUs,
      icon: AppAssets.svg.appSvg.contactUs.svg(),
      onTap: () => ContactUsSheet.show(Go.context),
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
  ];

  /// Destructive grouped section: logout & delete account.
  static List<MoreItemEntity> get dangerItems => [
    MoreItemEntity(
      title: LocaleKeys.logout,
      icon: AppAssets.svg.appSvg.logoutSvg.svg(),
      onTap: () async => await logOut(),
      isDanger: true,
    ),
    MoreItemEntity(
      title: LocaleKeys.settingsDeleteAccount,
      icon: AppAssets.svg.appSvg.deleteAccount.svg(),
      onTap: () => Go.to(const SettingsScreen()),
      isDanger: true,
    ),
  ];
}
