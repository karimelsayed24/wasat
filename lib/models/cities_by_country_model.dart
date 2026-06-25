class CitiesByCountryModel {
  final String key;
  final String msg;
  final List<dynamic> data;

  CitiesByCountryModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory CitiesByCountryModel.fromJson(Map<String, dynamic> json) => CitiesByCountryModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
