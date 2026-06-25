class BrowseAdsModel {
  final String key;
  final String msg;
  final List<dynamic> data;

  BrowseAdsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory BrowseAdsModel.fromJson(Map<String, dynamic> json) => BrowseAdsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
