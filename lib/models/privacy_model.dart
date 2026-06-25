class PrivacyModel {
  final String key;
  final String msg;

  PrivacyModel({
    required this.key,
    required this.msg,
  });

  factory PrivacyModel.fromJson(Map<String, dynamic> json) => PrivacyModel(
    key: json["key"],
    msg: json["msg"],
  );
}
