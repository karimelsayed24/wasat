import '../../../../config/language/locale_keys.g.dart';

class NotificationItemEntity {
  final String id;
  final String title;
  final String description;
  final String date;

  const NotificationItemEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });

  static List<NotificationItemEntity> get mockData {
    return List.generate(
      6,
      (i) => NotificationItemEntity(
        id: '${i + 1}',
        title: LocaleKeys.notifCardTitle,
        description: LocaleKeys.notifCardDesc,
        date: LocaleKeys.notifSampleDate,
      ),
    );
  }
}
