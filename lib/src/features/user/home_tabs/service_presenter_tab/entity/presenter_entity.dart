import '../../../../../config/language/locale_keys.g.dart';

class PresenterEntity {
  final String id;
  final String name;
  final String workingHours;
  final String location;
  final double rating;
  final String? imageUrl;
  final List<String> imageUrls;

  const PresenterEntity({
    required this.id,
    required this.name,
    required this.workingHours,
    required this.location,
    required this.rating,
    this.imageUrl,
    this.imageUrls = const [
      'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800',
      'https://images.unsplash.com/photo-1558655146-9f40138edfeb?w=800',
      'https://images.unsplash.com/photo-1626785774573-4b799315345d?w=800',
    ],
  });

  static List<PresenterEntity> get mock => [
    PresenterEntity(
      id: '1',
      name: LocaleKeys.presenterRiyadhMarket,
      workingHours: 'خلال يومين',
      location: LocaleKeys.presenterLocRiyadh,
      rating: 4.0,
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    ),
    PresenterEntity(
      id: '2',
      name: LocaleKeys.presenterJeddahMarket,
      workingHours: 'خلال 3 أيام',
      location: LocaleKeys.presenterLocJeddah,
      rating: 4.5,
      imageUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400',
    ),
    PresenterEntity(
      id: '3',
      name: LocaleKeys.presenterDammamCenter,
      workingHours: 'خلال 5 أيام',
      location: LocaleKeys.presenterLocDammam,
      rating: 3.8,
      imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
    ),
    PresenterEntity(
      id: '4',
      name: LocaleKeys.presenterKhobarComplex,
      workingHours: 'خلال أسبوع',
      location: LocaleKeys.presenterLocKhobar,
      rating: 4.2,
      imageUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
    ),
    PresenterEntity(
      id: '5',
      name: LocaleKeys.presenterMedinaMarket,
      workingHours: 'خلال 4 أيام',
      location: LocaleKeys.presenterLocMedina,
      rating: 4.1,
      imageUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
    ),
    PresenterEntity(
      id: '6',
      name: LocaleKeys.presenterAbhaMarket,
      workingHours: 'خلال 3 أيام',
      location: LocaleKeys.presenterLocAbha,
      rating: 4.3,
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
    ),
  ];
}

class PresenterCategoryTab {
  final String id;
  final String title;

  const PresenterCategoryTab({required this.id, required this.title});

  static List<PresenterCategoryTab> get tabs => [
    PresenterCategoryTab(id: 'market', title: LocaleKeys.presenterTabMarket),
    PresenterCategoryTab(id: 'medical', title: LocaleKeys.presenterTabMedical),
    PresenterCategoryTab(id: 'doctors', title: LocaleKeys.presenterTabDoctors),
    PresenterCategoryTab(id: 'home', title: LocaleKeys.presenterTabHomeServices),
  ];
}
