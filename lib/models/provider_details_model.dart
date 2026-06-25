class ProviderDetailsModel {
  final String key;
  final String msg;

  ProviderDetailsModel({
    required this.key,
    required this.msg,
  });

  factory ProviderDetailsModel.fromJson(Map<String, dynamic> json) => ProviderDetailsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
