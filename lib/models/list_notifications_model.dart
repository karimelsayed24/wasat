class ListNotificationsModel {
  final String key;
  final String msg;

  ListNotificationsModel({
    required this.key,
    required this.msg,
  });

  factory ListNotificationsModel.fromJson(Map<String, dynamic> json) => ListNotificationsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
