class AboutUsModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  AboutUsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory AboutUsModel.fromJson(Map<String, dynamic> json) => AboutUsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
