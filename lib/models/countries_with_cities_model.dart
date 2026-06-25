class CountriesWithCitiesModel {
  final String key;
  final String msg;
  final List<dynamic> data;

  CountriesWithCitiesModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory CountriesWithCitiesModel.fromJson(Map<String, dynamic> json) => CountriesWithCitiesModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
