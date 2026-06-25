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
      'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=800',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=800',
      'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=800',
    ],
  });

  static List<PresenterEntity> get mock => [
    PresenterEntity(
      id: '1',
      name: LocaleKeys.presenterRiyadhMarket,
      workingHours: '10ص - 8 م',
      location: LocaleKeys.presenterLocRiyadh,
      rating: 4.0,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400',
    ),
    PresenterEntity(
      id: '2',
      name: LocaleKeys.presenterJeddahMarket,
      workingHours: '9ص - 10م',
      location: LocaleKeys.presenterLocJeddah,
      rating: 4.5,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400',
    ),
    PresenterEntity(
      id: '3',
      name: LocaleKeys.presenterDammamCenter,
      workingHours: '11ص - 9م',
      location: LocaleKeys.presenterLocDammam,
      rating: 3.8,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400',
    ),
    PresenterEntity(
      id: '4',
      name: LocaleKeys.presenterKhobarComplex,
      workingHours: '10ص - 11م',
      location: LocaleKeys.presenterLocKhobar,
      rating: 4.2,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400',
    ),
    PresenterEntity(
      id: '5',
      name: LocaleKeys.presenterMedinaMarket,
      workingHours: '10ص - 9 م',
      location: LocaleKeys.presenterLocMedina,
      rating: 4.1,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400',
    ),
    PresenterEntity(
      id: '6',
      name: LocaleKeys.presenterAbhaMarket,
      workingHours: '9ص - 8م',
      location: LocaleKeys.presenterLocAbha,
      rating: 4.3,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400',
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
