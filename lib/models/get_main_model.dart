class GetMainModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  GetMainModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory GetMainModel.fromJson(Map<String, dynamic> json) => GetMainModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
