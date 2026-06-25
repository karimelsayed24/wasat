class ProviderRatesModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  ProviderRatesModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ProviderRatesModel.fromJson(Map<String, dynamic> json) => ProviderRatesModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
