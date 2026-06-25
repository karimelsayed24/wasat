import 'package:flutter/material.dart';

import '../../../../config/language/locale_keys.g.dart';
import '../../../../config/res/assets.gen.dart';
import '../../../../config/res/config_imports.dart';
import '../../../../core/navigation/navigator.dart';
import '../../../user/home_tabs/more_tab/entity/more_menu_item_entity.dart';
import '../../change_phone/presentation/widgets/new_phone_sheet.dart';
import '../../edit_profile/presentation/screens/edit_profile_screen.dart';
import '../presentation/widgets/dialogs/delete_account_sheet.dart';

class SettingsItemEntity {
  static List<MoreItemEntity> get generalItems => [
    MoreItemEntity(
      title: LocaleKeys.settingsEditProfile,
      icon: AppAssets.svg.appSvg.userCircle.svg(
        color: AppColors.greyDark,
      ),
      onTap: () => Go.to(const EditProfileScreen()),
    ),
    MoreItemEntity(
      title: LocaleKeys.settingsNotifications,
      icon: AppAssets.svg.appSvg.notification.svg(
        color: AppColors.greyDark,
      ),
      useSwitch: true,
      onTap: () {},
    ),
    MoreItemEntity(
      title: LocaleKeys.settingsLanguages,
      icon: const Icon(Icons.translate_outlined),
      useSwitch: true,
      onTap: () {},
    ),
    MoreItemEntity(
      title: LocaleKeys.changePhone,
      icon: const Icon(Icons.phone_outlined),
      onTap: () => NewPhoneSheet.show(Go.context),
    ),
    MoreItemEntity(
      title: LocaleKeys.settingsDeleteAccount,
      icon: AppAssets.svg.appSvg.delete.svg(
        color: AppColors.greyDark,
      ),
      onTap: () => DeleteAccountSheet.show(Go.context),
    ),
  ];
}
