class ToggleFavoriteModel {
  final String key;
  final String msg;

  ToggleFavoriteModel({
    required this.key,
    required this.msg,
  });

  factory ToggleFavoriteModel.fromJson(Map<String, dynamic> json) => ToggleFavoriteModel(
    key: json["key"],
    msg: json["msg"],
  );
}
