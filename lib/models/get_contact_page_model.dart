class GetContactPageModel {
  final String key;
  final String msg;

  GetContactPageModel({
    required this.key,
    required this.msg,
  });

  factory GetContactPageModel.fromJson(Map<String, dynamic> json) => GetContactPageModel(
    key: json["key"],
    msg: json["msg"],
  );
}
