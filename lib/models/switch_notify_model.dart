class SwitchNotifyModel {
  final String key;
  final String msg;

  SwitchNotifyModel({
    required this.key,
    required this.msg,
  });

  factory SwitchNotifyModel.fromJson(Map<String, dynamic> json) => SwitchNotifyModel(
    key: json["key"],
    msg: json["msg"],
  );
}
