import 'package:flutter/material.dart';

import '../../../../../config/language/locale_keys.g.dart';

class HomeCategoryEntity {
  final String id;
  final String title;
  final IconData icon;

  const HomeCategoryEntity({
    required this.id,
    required this.title,
    required this.icon,
  });

  static List<HomeCategoryEntity> get mock => [
    HomeCategoryEntity(
      id: 'car',
      title: LocaleKeys.categoryCarCleaning,
      icon: Icons.directions_car_outlined,
    ),
    HomeCategoryEntity(
      id: 'maintenance',
      title: LocaleKeys.categoryMaintenance,
      icon: Icons.settings_outlined,
    ),
    HomeCategoryEntity(
      id: 'education',
      title: LocaleKeys.categoryEducation,
      icon: Icons.school_outlined,
    ),
    HomeCategoryEntity(
      id: 'cafe',
      title: LocaleKeys.categoryCafe,
      icon: Icons.local_cafe_outlined,
    ),
    HomeCategoryEntity(
      id: 'beauty',
      title: LocaleKeys.categoryBeauty,
      icon: Icons.face_retouching_natural_outlined,
    ),
    HomeCategoryEntity(
      id: 'cleaning',
      title: LocaleKeys.categoryCleaning,
      icon: Icons.cleaning_services_outlined,
    ),
    HomeCategoryEntity(
      id: 'consultations',
      title: LocaleKeys.categoryConsultations,
      icon: Icons.support_agent_outlined,
    ),
    HomeCategoryEntity(
      id: 'restaurants',
      title: LocaleKeys.categoryRestaurants,
      icon: Icons.restaurant_outlined,
    ),
  ];
}

class HomeStatEntity {
  final String title;
  final int count;
  final Color background;
  final Color foreground;
  final IconData icon;

  const HomeStatEntity({
    required this.title,
    required this.count,
    required this.background,
    required this.foreground,
    required this.icon,
  });
}
