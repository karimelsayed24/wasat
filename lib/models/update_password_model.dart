class UpdatePasswordModel {
  final String key;
  final String msg;

  UpdatePasswordModel({
    required this.key,
    required this.msg,
  });

  factory UpdatePasswordModel.fromJson(Map<String, dynamic> json) => UpdatePasswordModel(
    key: json["key"],
    msg: json["msg"],
  );
}
