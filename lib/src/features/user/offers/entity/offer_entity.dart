import '../../../../config/language/locale_keys.g.dart';

class OfferEntity {
  final String providerName;
  final String description;
  final String duration;
  final String? thumbnail;
  final bool saved;

  const OfferEntity({
    required this.providerName,
    required this.description,
    required this.duration,
    this.thumbnail,
    this.saved = false,
  });

  static List<OfferEntity> get mockData {
    return List.generate(
      6,
      (i) => OfferEntity(
        providerName: LocaleKeys.homeHeroOfferTitle,
        description: LocaleKeys.offerDescriptionSample,
        duration: LocaleKeys.offerDurationTwoDays,
        saved: i.isEven,
      ),
    );
  }
}
