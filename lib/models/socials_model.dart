class SocialsModel {
  final String key;
  final String msg;

  SocialsModel({
    required this.key,
    required this.msg,
  });

  factory SocialsModel.fromJson(Map<String, dynamic> json) => SocialsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
