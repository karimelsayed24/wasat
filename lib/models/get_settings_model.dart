class GetSettingsModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  GetSettingsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory GetSettingsModel.fromJson(Map<String, dynamic> json) => GetSettingsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
