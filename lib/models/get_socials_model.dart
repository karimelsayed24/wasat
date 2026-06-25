class GetSocialsModel {
  final String key;
  final String msg;
  final List<dynamic> data;

  GetSocialsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory GetSocialsModel.fromJson(Map<String, dynamic> json) => GetSocialsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
