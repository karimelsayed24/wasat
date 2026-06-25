import 'package:easy_localization/easy_localization.dart';

import '../../../../config/language/locale_keys.g.dart';

class AddBookingProviderEntity {
  final String id;
  final String name;
  final String phone;
  final String location;
  final String serviceTitle;
  final String serviceDescription;
  final int price;
  final String date;
  final List<String> images;

  const AddBookingProviderEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.location,
    required this.serviceTitle,
    required this.serviceDescription,
    required this.price,
    required this.date,
    this.images = const [],
  });

  static List<AddBookingProviderEntity> get mockData {
    return List.generate(
      4,
      (i) => AddBookingProviderEntity(
        id: '${i + 1}',
        name: '${i + 1}- ${LocaleKeys.addBookingProviderSample.tr()}',
        phone: LocaleKeys.addBookingProviderPhoneSample,
        location: LocaleKeys.addBookingProviderLocationSample,
        serviceTitle: LocaleKeys.addBookingServiceTitleSample,
        serviceDescription: LocaleKeys.addBookingServiceDescriptionSample,
        price: 150,
        date: LocaleKeys.addBookingDateSample,
      ),
    );
  }
}
