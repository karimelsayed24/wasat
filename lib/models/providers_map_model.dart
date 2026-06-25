class ProvidersMapModel {
  final String key;
  final String msg;

  ProvidersMapModel({
    required this.key,
    required this.msg,
  });

  factory ProvidersMapModel.fromJson(Map<String, dynamic> json) => ProvidersMapModel(
    key: json["key"],
    msg: json["msg"],
  );
}
