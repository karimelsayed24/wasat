class ProviderAdsModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  ProviderAdsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ProviderAdsModel.fromJson(Map<String, dynamic> json) => ProviderAdsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
