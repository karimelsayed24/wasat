class ListFavoritesModel {
  final String key;
  final String msg;

  ListFavoritesModel({
    required this.key,
    required this.msg,
  });

  factory ListFavoritesModel.fromJson(Map<String, dynamic> json) => ListFavoritesModel(
    key: json["key"],
    msg: json["msg"],
  );
}
