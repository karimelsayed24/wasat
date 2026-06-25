class ListProvidersModel {
  final String key;
  final String msg;

  ListProvidersModel({
    required this.key,
    required this.msg,
  });

  factory ListProvidersModel.fromJson(Map<String, dynamic> json) => ListProvidersModel(
    key: json["key"],
    msg: json["msg"],
  );
}
