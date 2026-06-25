class ProviderCategoriesModel {
  final String key;
  final String msg;

  ProviderCategoriesModel({
    required this.key,
    required this.msg,
  });

  factory ProviderCategoriesModel.fromJson(Map<String, dynamic> json) => ProviderCategoriesModel(
    key: json["key"],
    msg: json["msg"],
  );
}
