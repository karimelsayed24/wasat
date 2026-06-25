class CountUnreadModel {
  final String key;
  final String msg;

  CountUnreadModel({
    required this.key,
    required this.msg,
  });

  factory CountUnreadModel.fromJson(Map<String, dynamic> json) => CountUnreadModel(
    key: json["key"],
    msg: json["msg"],
  );
}
