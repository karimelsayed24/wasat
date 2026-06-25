class ListCitiesModel {
  final String key;
  final String msg;
  final List<dynamic> data;

  ListCitiesModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ListCitiesModel.fromJson(Map<String, dynamic> json) => ListCitiesModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
