class ListCountriesModel {
  final String key;
  final String msg;
  final List<dynamic> data;

  ListCountriesModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ListCountriesModel.fromJson(Map<String, dynamic> json) => ListCountriesModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
