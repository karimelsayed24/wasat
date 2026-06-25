class DeleteAllNotificationsModel {
  final String key;
  final String msg;

  DeleteAllNotificationsModel({
    required this.key,
    required this.msg,
  });

  factory DeleteAllNotificationsModel.fromJson(Map<String, dynamic> json) => DeleteAllNotificationsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
