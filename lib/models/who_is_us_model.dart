class WhoIsUsModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  WhoIsUsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory WhoIsUsModel.fromJson(Map<String, dynamic> json) => WhoIsUsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
