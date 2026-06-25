class ProviderDateTimeSlotsModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  ProviderDateTimeSlotsModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ProviderDateTimeSlotsModel.fromJson(Map<String, dynamic> json) => ProviderDateTimeSlotsModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
