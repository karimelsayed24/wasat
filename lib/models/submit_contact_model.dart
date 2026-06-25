class SubmitContactModel {
  final String key;
  final String msg;

  SubmitContactModel({
    required this.key,
    required this.msg,
  });

  factory SubmitContactModel.fromJson(Map<String, dynamic> json) => SubmitContactModel(
    key: json["key"],
    msg: json["msg"],
  );
}
