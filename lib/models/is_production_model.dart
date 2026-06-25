class IsProductionModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  IsProductionModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory IsProductionModel.fromJson(Map<String, dynamic> json) => IsProductionModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
