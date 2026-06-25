class ChangeLanguageModel {
  final String key;
  final String msg;

  ChangeLanguageModel({
    required this.key,
    required this.msg,
  });

  factory ChangeLanguageModel.fromJson(Map<String, dynamic> json) => ChangeLanguageModel(
    key: json["key"],
    msg: json["msg"],
  );
}
