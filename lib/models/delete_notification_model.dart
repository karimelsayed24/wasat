class DeleteNotificationModel {
  final String key;
  final String msg;

  DeleteNotificationModel({
    required this.key,
    required this.msg,
  });

  factory DeleteNotificationModel.fromJson(Map<String, dynamic> json) => DeleteNotificationModel(
    key: json["key"],
    msg: json["msg"],
  );
}
