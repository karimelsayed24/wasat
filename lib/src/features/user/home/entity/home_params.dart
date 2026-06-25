 import 'package:flutter/material.dart';
import '../../../../config/language/locale_keys.g.dart';
import '../../../../config/res/assets.gen.dart';
import '../../../../config/res/config_imports.dart';
import '../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../core/widgets/dialogs/visitor_pop_up.dart';
import '../../../../core/widgets/navigation_bar/navigation_bar_entity.dart';

class HomeParams {
  HomeParams({int initialIndex = 0})
    : selectedIndexNotifier = ValueNotifier<int>(initialIndex) {
    _instance = this;
  }

  static HomeParams? _instance;
  static HomeParams get instance => _instance!;

  final ValueNotifier<int> selectedIndexNotifier;

  void dispose() {
    if (identical(_instance, this)) _instance = null;
    selectedIndexNotifier.dispose();
  }

  String visitorDesc(int value) {
    switch (value) {
      case 1:
        return LocaleKeys.navServicePresenter;
      case 2:
        return LocaleKeys.navMap;
      case 3:
        return LocaleKeys.navMyBooking;
      default:
        return ConstantManager.emptyText;
    }
  }

  void updateNavValue(int value) {
    // if (UserCubit.instance.isUserLoggedIn) {
      selectedIndexNotifier.value = value;
    // } else {
    //   if (value == 0 || value == 4) {
    //     selectedIndexNotifier.value = value;
    //   } else {
    //     visitorDialog(visitorDesc(value));
    //   }
    // }
  }

  List<NavigationBarEntity> get navTabs => [
    NavigationBarEntity(
      text: LocaleKeys.navHome,
      icon: AppAssets.svg.appSvg.home.path,
    ),
    NavigationBarEntity(
      text: LocaleKeys.navServicePresenter,
      icon: AppAssets.svg.appSvg.services.path,
    ),
    NavigationBarEntity(
      text: LocaleKeys.navMap,
      icon: AppAssets.svg.appSvg.map.path,
    ),
    NavigationBarEntity(
      text: LocaleKeys.navMyBooking,
      icon: AppAssets.svg.appSvg.booking.path,
    ),
    NavigationBarEntity(
      text: LocaleKeys.navMore,
      icon: AppAssets.svg.appSvg.more.path,
    ),
  ];
}
