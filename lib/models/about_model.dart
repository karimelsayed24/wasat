class AboutModel {
  final String key;
  final String msg;

  AboutModel({
    required this.key,
    required this.msg,
  });

  factory AboutModel.fromJson(Map<String, dynamic> json) => AboutModel(
    key: json["key"],
    msg: json["msg"],
  );
}
