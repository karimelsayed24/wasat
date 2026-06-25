class ListComplaintsModel {
  final String key;
  final String msg;

  ListComplaintsModel({
    required this.key,
    required this.msg,
  });

  factory ListComplaintsModel.fromJson(Map<String, dynamic> json) => ListComplaintsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
